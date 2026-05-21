import 'package:flutter/material.dart';
import 'package:responsi/models/spell.dart';

class SpellCard extends StatelessWidget {
  final Spell spell;
  final IconButton rightIcon;

  const SpellCard({
    required this.spell,
    required this.rightIcon,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Icon(Icons.book),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  spell.spell,
                                  overflow: TextOverflow.clip,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600
                                  )
                                ),
                                Text(
                                  overflow: TextOverflow.ellipsis,
                                  spell.use
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    rightIcon
                  ],
                ),
              ),
            );
  }

}