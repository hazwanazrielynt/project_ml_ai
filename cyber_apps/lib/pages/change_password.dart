import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ChangePasswordPage
    extends StatelessWidget {

  const ChangePasswordPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFF0A0909),

      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 18,
          ),

          child: Column(
            children: [

              // header
              Row(
                children: [

                  // back button
                  Container(
                    width: 40,
                    height: 40,

                    decoration:
                        BoxDecoration(
                      shape:
                          BoxShape.circle,

                      border: Border.all(
                        color:
                            Colors.white,
                        width: 0.5,
                      ),
                    ),

                    child: IconButton(
                      padding:
                          EdgeInsets.zero,

                      onPressed: () {
                        Navigator.pop(
                            context);
                      },

                      icon: const Icon(
                        LucideIcons
                            .chevronLeft,

                        color:
                            Colors.white,
                        size: 20,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // title
                  const Text(
                    'Change Password',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  const SizedBox(
                      width: 40),
                ],
              ),

              const SizedBox(height: 42),

              // card
              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                        18),

                decoration: BoxDecoration(
                  color:
                      const Color(0xFF222222),

                  borderRadius:
                      BorderRadius.circular(
                          24),

                  border: Border.all(
                    color: const Color(
                        0xFFD4CACA),

                    width: 0.5,
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    // new password
                    const Text(
                      'New Password',

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontSize: 15,

                        fontWeight:
                            FontWeight
                                .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 12),

                    Container(
                      height: 42,

                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 14,
                      ),

                      alignment:
                          Alignment
                              .centerLeft,

                      decoration:
                          BoxDecoration(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    7),

                        border:
                            Border.all(
                          color:
                              Colors.white24,
                          width: 0.5,
                        ),
                      ),

                      child: const Text(
                        'Type new password',

                        style: TextStyle(
                          color: Color(
                              0xFFC4C4C4),

                          fontSize: 12,

                          fontWeight:
                              FontWeight
                                  .w500,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    // re password
                    const Text(
                      'Re Password',

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontSize: 15,

                        fontWeight:
                            FontWeight
                                .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 12),

                    Container(
                      height: 42,

                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 14,
                      ),

                      alignment:
                          Alignment
                              .centerLeft,

                      decoration:
                          BoxDecoration(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    7),

                        border:
                            Border.all(
                          color:
                              Colors.white24,
                          width: 0.5,
                        ),
                      ),

                      child: const Text(
                        'Type re password',

                        style: TextStyle(
                          color: Color(
                              0xFFC4C4C4),

                          fontSize: 12,

                          fontWeight:
                              FontWeight
                                  .w500,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 44),

                    // save button
                    Align(
                      alignment:
                          Alignment
                              .centerRight,

                      child:
                          GestureDetector(
                        onTap: () {},

                        child: Container(
                          width: 110,
                          height: 34,

                          decoration:
                              ShapeDecoration(
                            color:
                                const Color(
                                    0xFF3E4FC1),

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                      7),
                            ),
                          ),

                          child:
                              const Center(
                            child: Text(
                              'Save',

                              textAlign:
                                  TextAlign
                                      .center,

                              style:
                                  TextStyle(
                                color: Colors
                                    .white,

                                fontSize:
                                    15,

                                fontWeight:
                                    FontWeight
                                        .w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}