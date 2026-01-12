import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_stripe/flutter_stripe.dart';

class GoPremiem extends StatefulWidget {
  const GoPremiem({super.key});

  @override
  _GoPremiemState createState() => _GoPremiemState();
}

class _GoPremiemState extends State<GoPremiem> {
  bool _loading = false;
  //sk_test_51SKH8gIgGg35yfja7BshXfR9TSCXH3oXCpDTAGCKKVNEw4yC4ZsvOZJBsxXV4a6afcSFA0fe1hRN36yNNaIZfCtt00QNqKHSRz
  // final String _stripeSecretKey =
  //     'YOUR_STRIPE_SECRET_KEY';
  final int _amount = 500;

  Future<Map<String, dynamic>> _createPaymentIntent(
    int amount,
    String currency,
  ) async {
    final uri = Uri.parse('https://api.stripe.com/v1/payment_intents');
    final response = await http.post(
      uri,
      headers: {
        'Authorization': 'Bearer $_stripeSecretKey',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'amount': amount.toString(),
        'currency': currency,
        'payment_method_types[]': 'card',
      },
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to create PaymentIntent: ${response.body}');
    }
    return jsonDecode(response.body);
  }

  Future<void> _handleBuyPress() async {
    setState(() => _loading = true);
    try {
      final intent = await _createPaymentIntent(_amount, 'usd');
      final clientSecret = intent['client_secret'];
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Task Manager (Dev)',
        ),
      );
      await Stripe.instance.presentPaymentSheet();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Payment successful — thank you!')),
        );
      }
    } on StripeException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment canceled: ${e.error.localizedMessage}'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Payment failed: $e')));
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _loading ? null : _handleBuyPress,
      child: SizedBox(
        child: Stack(
          children: [
            Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.star, color: Colors.white, size: 10),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Buy Me A Coffee?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Help me to be a better dev!',
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              right: 15,
              bottom: 15,
              top: 15,
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: _loading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
