;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass MotionLaptopDefaultGameInputMapping (PersistentInputMapping)
  ())

    
(defun MotionLaptopDefaultGameInputMapping.jnew_0 ()
  (let ((this (make-instance 'MotionLaptopDefaultGameInputMapping)))
    (MotionLaptopDefaultGameInputMapping.jinit_0 this)
    this))

(defun MotionLaptopDefaultGameInputMapping.jinit_0 (this)
  (let (l_pcKeyFactory l_inputToGameKeyMapping l_gameKeyFactory l_touchMotionGestureFactory l_basicTouchInputFactory)
    (cl-block jreturn
        (progn (JR.superInit "PersistentInputMapping" 1 this (slot-value (GamePersistanceStrings.jm_getInstance_0) 'f_DEFAULT_INPUT_MAPPING_RECORD_ID)) nil)
        (setf l_pcKeyFactory (PCKeyFactory.jm_getInstance_0))
        (setf l_inputToGameKeyMapping (jm_getInputMapping_0 this))
        (setf l_gameKeyFactory (GameKeyFactory.jm_getInstance_0))
        (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
        (setf l_basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_FIRE) (slot-value l_pcKeyFactory 'f_ENTER))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM1) (slot-value l_pcKeyFactory 'f_FOUR))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM1) (slot-value l_pcKeyFactory 'f__P))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM1) (slot-value l_pcKeyFactory 'f_p))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_pcKeyFactory 'f_DPAD_UP))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_pcKeyFactory 'f_DPAD_DOWN))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_pcKeyFactory 'f_DPAD_LEFT))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_pcKeyFactory 'f_DPAD_RIGHT))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM7) (slot-value l_pcKeyFactory 'f__Y))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM9) (slot-value l_pcKeyFactory 'f__I))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_pcKeyFactory 'f__U))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_pcKeyFactory 'f__H))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_pcKeyFactory 'f__J))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_pcKeyFactory 'f__N))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM5) (slot-value l_pcKeyFactory 'f__M))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM7) (slot-value l_pcKeyFactory 'f_y))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM9) (slot-value l_pcKeyFactory 'f_i))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_pcKeyFactory 'f_u))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_pcKeyFactory 'f_h))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_pcKeyFactory 'f_j))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_pcKeyFactory 'f_n))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM5) (slot-value l_pcKeyFactory 'f_m))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM7) (slot-value l_pcKeyFactory 'f__Q))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM9) (slot-value l_pcKeyFactory 'f__E))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_pcKeyFactory 'f__W))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_pcKeyFactory 'f__A))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_pcKeyFactory 'f__D))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_pcKeyFactory 'f__S))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM5) (slot-value l_pcKeyFactory 'f__X))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM7) (slot-value l_pcKeyFactory 'f_q))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM9) (slot-value l_pcKeyFactory 'f_e))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_pcKeyFactory 'f_w))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_pcKeyFactory 'f_a))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_pcKeyFactory 'f_d))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_pcKeyFactory 'f_s))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM5) (slot-value l_pcKeyFactory 'f_x))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_touchMotionGestureFactory 'f_UP))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_touchMotionGestureFactory 'f_DOWN))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_touchMotionGestureFactory 'f_LEFT))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_touchMotionGestureFactory 'f_RIGHT))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_UP) (slot-value l_basicTouchInputFactory 'f_UP))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEFT) (slot-value l_basicTouchInputFactory 'f_LEFT))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_RIGHT) (slot-value l_basicTouchInputFactory 'f_RIGHT))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_DOWN) (slot-value l_basicTouchInputFactory 'f_DOWN))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM0) (slot-value l_basicTouchInputFactory 'f_SPECIAL_BUTTON_FIVE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM7) (slot-value l_basicTouchInputFactory 'f_SPECIAL_BUTTON_FOUR))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM9) (slot-value l_basicTouchInputFactory 'f_SPECIAL_BUTTON_THREE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM1) (slot-value l_basicTouchInputFactory 'f_SPECIAL_BUTTON_TWO))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM3) (slot-value l_basicTouchInputFactory 'f_SPECIAL_BUTTON_ONE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM2) (slot-value l_basicTouchInputFactory 'f_SPECIAL_BUTTON_SIX))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM3) (slot-value l_pcKeyFactory 'f_THREE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM0) (slot-value l_pcKeyFactory 'f_ZERO))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM0) (slot-value l_pcKeyFactory 'f_ONE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_NUM0) (slot-value l_pcKeyFactory 'f_SPACE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_POUND) (slot-value l_pcKeyFactory 'f_DEL))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_POUND) (slot-value l_pcKeyFactory 'f_TWO))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_STAR) (slot-value l_pcKeyFactory 'f_ESCAPE))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_KEY_STAR) (slot-value l_pcKeyFactory 'f_STAR))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEVEL_DOWN) (slot-value l_pcKeyFactory 'f_COMMA))
        (jm_add_2 l_inputToGameKeyMapping (slot-value l_gameKeyFactory 'f_LEVEL_UP) (slot-value l_pcKeyFactory 'f_PERIOD))))
  this)
(JR.inheritStatics "MotionLaptopDefaultGameInputMapping" "PersistentInputMapping")


(JR.classPackage "MotionLaptopDefaultGameInputMapping" "org.allbinary.game.input")

