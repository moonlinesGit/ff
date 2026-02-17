import 'package:flutter/material.dart';
import 'package:moonlinks/functions/context_extension.dart';

enum ServiceStatus {
  available,
  added,
  subscribed,
}

class PriceCard extends StatefulWidget {
  final String planType;
  final String price;
  final bool isAvailable;
  final String duration;
  final VoidCallback addToCart;
  const PriceCard(
      {super.key,
      required this.planType,
      required this.price,
      required this.duration,
      required this.addToCart,
      required this.isAvailable});

  @override
  State<PriceCard> createState() => _PriceCard();
}

class _PriceCard extends State<PriceCard> {
  final List<Widget> standard = [
    Text(textAlign: TextAlign.center, '• 30 Images'),
    Text(textAlign: TextAlign.center, '• Order Method'),
    Text(textAlign: TextAlign.center, '• Color Patterns'),
    Text(textAlign: TextAlign.center, '• Logo'),
    Text(textAlign: TextAlign.center, '• Banner'),
    Text(textAlign: TextAlign.center, '• Offer'),
    Text(textAlign: TextAlign.center, '• Unlimited Categories & Items'),
    Text(textAlign: TextAlign.center, '• Fonts'),
    Text(textAlign: TextAlign.center, '• QR-code Generated'),
    Text(textAlign: TextAlign.center, '• MOON LINKS Hosting'),
  ];
  final List<Widget> pro = [
    Text(textAlign: TextAlign.center, '• 150 Images'),
    Text(textAlign: TextAlign.center, '• Color Patterns'),
    Text(textAlign: TextAlign.center, '• Ordering Method'),
    Text(textAlign: TextAlign.center, '• Logo'),
    Text(textAlign: TextAlign.center, '• Banner'),
    Text(textAlign: TextAlign.center, '• Offer'),
    Text(textAlign: TextAlign.center, '• Unlimited Categories & Items'),
    Text(textAlign: TextAlign.center, '• Fonts'),
    Text(textAlign: TextAlign.center, '• QR-code Generated'),
    Text(textAlign: TextAlign.center, '• MOON LINKS Hosting'),
    Text(textAlign: TextAlign.center, '• Open / Close Timers'),
    Text(textAlign: TextAlign.center, '• Feedback'),
    Text(textAlign: TextAlign.center, '• 3 Social Media Links')
  ];
  final List<Widget> premium = [
    Text(textAlign: TextAlign.center, '• 300 images'),
    Text(textAlign: TextAlign.center, '• Color Patterns'),
    Text(textAlign: TextAlign.center, '• Ordering Method'),
    Text(textAlign: TextAlign.center, '• Logo'),
    Text(textAlign: TextAlign.center, '• Banner'),
    Text(textAlign: TextAlign.center, '• Offer'),
    Text(textAlign: TextAlign.center, '• Unlimited Categories & Items'),
    Text(textAlign: TextAlign.center, '• Fonts'),
    Text(textAlign: TextAlign.center, '• QR-code Generated'),
    Text(textAlign: TextAlign.center, '• MOON LINKS Hosting'),
    Text(textAlign: TextAlign.center, '• Open / Close Timers'),
    Text(textAlign: TextAlign.center, '• Feedback'),
    Text(textAlign: TextAlign.center, '• category images upload'),
    Text(textAlign: TextAlign.center, '• Unlimited social media links'),
    Text(textAlign: TextAlign.center, '• Country/Branch Locations'),
    Text(textAlign: TextAlign.center, '• Real-Time Animations'),
    Text(textAlign: TextAlign.center, '• Analytics'),
    Text(textAlign: TextAlign.center, '• Translate Up To 6 languages'),
    Text(textAlign: TextAlign.center, '• Unlimited Images Add Ons'),
    Text(textAlign: TextAlign.center, '• enhanced SEO and digital marketing'),
    Text(textAlign: TextAlign.center, '• 24/7 priority support'),
  ];
  bool isOpen = false;
  @override
  Widget build(BuildContext context) {
    return Container(
        width: context.isWide
            ? context.screenWidth * .3
            : context.screenWidth * .8,
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
            color: Colors.transparent,
            shape: BoxShape.rectangle,
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.circular(50)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.w800),
              widget.planType,
            ),
            const SizedBox(height: 10),
            /* Stack(
              alignment: Alignment.center,
              children: [
                  ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return const LinearGradient(
                      colors: [Colors.purple, Colors.transparent],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.srcIn,
                  child: SvgPicture.asset(
                    'icons/price-purple.svg',
                    width: double.infinity,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ), 
                Positioned(
                  top: 5,
                  child: Text(
                    style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.w800),
                    widget.planType,
                  ),
                )
              ],
            ),*/
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 5,
              children: [
                Text(
                    style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w600),
                    '\$ ${widget.price} / ${widget.duration}'),
                widget.duration != 'month'
                    ? Text(
                        style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.w400),
                        '(\$ ${widget.duration == '6months' ? double.parse(widget.price) / 6 : double.parse(widget.price) / 12} / month)')
                    : const SizedBox.shrink(),
                widget.isAvailable
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                                side: BorderSide(color: Colors.white, width: 2),
                                borderRadius:
                                    BorderRadiusGeometry.circular(30))),
                        onPressed: widget.addToCart,
                        child: Text(
                          'ADD TO CART',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500),
                        ))
                    : const SizedBox.shrink(),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      isOpen
                          ? const SizedBox.shrink()
                          : Text('View Plan Description'),
                      IconButton(
                          onPressed: () {
                            setState(() {
                              isOpen = !isOpen;
                            });
                          },
                          icon: Icon(
                            isOpen
                                ? Icons.arrow_upward_outlined
                                : Icons.arrow_downward_outlined,
                            color: Colors.white,
                            size: 30,
                          )),
                    ]),
                isOpen
                    ? ListView(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: widget.planType == 'STANDARD'
                            ? standard
                            : widget.planType == 'PRO'
                                ? pro
                                : premium,
                      )
                    : SizedBox.shrink()
              ],
            )
          ],
        ));
  }
}
