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

(defclass PCKeyFactory (JObject)
  ((f_UNKNOWN :initform nil)
   (f_ENTER :initform nil)
   (f__A :initform nil)
   (f__B :initform nil)
   (f__C :initform nil)
   (f__D :initform nil)
   (f__E :initform nil)
   (f__F :initform nil)
   (f__G :initform nil)
   (f__H :initform nil)
   (f__I :initform nil)
   (f__J :initform nil)
   (f__K :initform nil)
   (f__L :initform nil)
   (f__M :initform nil)
   (f__N :initform nil)
   (f__O :initform nil)
   (f__P :initform nil)
   (f__Q :initform nil)
   (f__R :initform nil)
   (f__S :initform nil)
   (f__T :initform nil)
   (f__U :initform nil)
   (f__V :initform nil)
   (f__W :initform nil)
   (f__X :initform nil)
   (f__Y :initform nil)
   (f__Z :initform nil)
   (f_a :initform nil)
   (f_b :initform nil)
   (f_c :initform nil)
   (f_d :initform nil)
   (f_e :initform nil)
   (f_f :initform nil)
   (f_g :initform nil)
   (f_h :initform nil)
   (f_i :initform nil)
   (f_j :initform nil)
   (f_k :initform nil)
   (f_l :initform nil)
   (f_m :initform nil)
   (f_n :initform nil)
   (f_o :initform nil)
   (f_p :initform nil)
   (f_q :initform nil)
   (f_r :initform nil)
   (f_s :initform nil)
   (f_t :initform nil)
   (f_u :initform nil)
   (f_v :initform nil)
   (f_w :initform nil)
   (f_x :initform nil)
   (f_y :initform nil)
   (f_z :initform nil)
   (f_ZERO :initform nil)
   (f_ONE :initform nil)
   (f_TWO :initform nil)
   (f_THREE :initform nil)
   (f_FOUR :initform nil)
   (f_FIVE :initform nil)
   (f_SIX :initform nil)
   (f_SEVEN :initform nil)
   (f_EIGHT :initform nil)
   (f_NINE :initform nil)
   (f_DPAD_UP :initform nil)
   (f_DPAD_DOWN :initform nil)
   (f_DPAD_LEFT :initform nil)
   (f_DPAD_RIGHT :initform nil)
   (f_DPAD_UP2 :initform nil)
   (f_DPAD_DOWN2 :initform nil)
   (f_DPAD_LEFT2 :initform nil)
   (f_DPAD_RIGHT2 :initform nil)
   (f_COMMA :initform nil)
   (f_SPACE :initform nil)
   (f_DEL :initform nil)
   (f_STAR :initform nil)
   (f_QUESTION :initform nil)
   (f_PERIOD :initform nil)
   (f_ESCAPE :initform nil)
   (f_BACK_SPACE :initform nil)))

(defvar PCKeyFactory.jcell_SINGLETON :jnone)
(defun PCKeyFactory.jstatic_SINGLETON ()
  (when (eq PCKeyFactory.jcell_SINGLETON :jnone) (setq PCKeyFactory.jcell_SINGLETON nil) (setq PCKeyFactory.jcell_SINGLETON (PCKeyFactory.jnew_0)))
  PCKeyFactory.jcell_SINGLETON)
(defun PCKeyFactory.jset_SINGLETON (value) (setq PCKeyFactory.jcell_SINGLETON value))
(gv-define-simple-setter PCKeyFactory.jstatic_SINGLETON PCKeyFactory.jset_SINGLETON)

(defun PCKeyFactory.jnew_0 ()
  (let ((this (make-instance 'PCKeyFactory)))
    (PCKeyFactory.jinit_0 this)
    this))

(defun PCKeyFactory.jinit_0 (this)
    (setf (slot-value this 'f_UNKNOWN) (PCGameKey.jnew_2 254 "UNKNOWN"))
    (setf (slot-value this 'f_ENTER) (PCGameKey.jnew_2 13 "Enter"))
    (setf (slot-value this 'f__A) (PCGameKey.jnew_2 65 "A"))
    (setf (slot-value this 'f__B) (PCGameKey.jnew_2 66 "B"))
    (setf (slot-value this 'f__C) (PCGameKey.jnew_2 67 "C"))
    (setf (slot-value this 'f__D) (PCGameKey.jnew_2 68 "D"))
    (setf (slot-value this 'f__E) (PCGameKey.jnew_2 69 "E"))
    (setf (slot-value this 'f__F) (PCGameKey.jnew_2 70 "F"))
    (setf (slot-value this 'f__G) (PCGameKey.jnew_2 71 "G"))
    (setf (slot-value this 'f__H) (PCGameKey.jnew_2 72 "H"))
    (setf (slot-value this 'f__I) (PCGameKey.jnew_2 73 "I"))
    (setf (slot-value this 'f__J) (PCGameKey.jnew_2 74 "J"))
    (setf (slot-value this 'f__K) (PCGameKey.jnew_2 75 "K"))
    (setf (slot-value this 'f__L) (PCGameKey.jnew_2 76 "L"))
    (setf (slot-value this 'f__M) (PCGameKey.jnew_2 77 "M"))
    (setf (slot-value this 'f__N) (PCGameKey.jnew_2 78 "N"))
    (setf (slot-value this 'f__O) (PCGameKey.jnew_2 79 "O"))
    (setf (slot-value this 'f__P) (PCGameKey.jnew_2 80 "P"))
    (setf (slot-value this 'f__Q) (PCGameKey.jnew_2 81 "Q"))
    (setf (slot-value this 'f__R) (PCGameKey.jnew_2 82 "R"))
    (setf (slot-value this 'f__S) (PCGameKey.jnew_2 83 "S"))
    (setf (slot-value this 'f__T) (PCGameKey.jnew_2 84 "T"))
    (setf (slot-value this 'f__U) (PCGameKey.jnew_2 85 "U"))
    (setf (slot-value this 'f__V) (PCGameKey.jnew_2 86 "V"))
    (setf (slot-value this 'f__W) (PCGameKey.jnew_2 87 "W"))
    (setf (slot-value this 'f__X) (PCGameKey.jnew_2 88 "X"))
    (setf (slot-value this 'f__Y) (PCGameKey.jnew_2 89 "Y"))
    (setf (slot-value this 'f__Z) (PCGameKey.jnew_2 90 "Z"))
    (setf (slot-value this 'f_a) (PCGameKey.jnew_2 97 "a"))
    (setf (slot-value this 'f_b) (PCGameKey.jnew_2 98 "b"))
    (setf (slot-value this 'f_c) (PCGameKey.jnew_2 99 "c"))
    (setf (slot-value this 'f_d) (PCGameKey.jnew_2 100 "d"))
    (setf (slot-value this 'f_e) (PCGameKey.jnew_2 101 "e"))
    (setf (slot-value this 'f_f) (PCGameKey.jnew_2 102 "f"))
    (setf (slot-value this 'f_g) (PCGameKey.jnew_2 103 "g"))
    (setf (slot-value this 'f_h) (PCGameKey.jnew_2 104 "h"))
    (setf (slot-value this 'f_i) (PCGameKey.jnew_2 105 "i"))
    (setf (slot-value this 'f_j) (PCGameKey.jnew_2 106 "j"))
    (setf (slot-value this 'f_k) (PCGameKey.jnew_2 107 "k"))
    (setf (slot-value this 'f_l) (PCGameKey.jnew_2 108 "l"))
    (setf (slot-value this 'f_m) (PCGameKey.jnew_2 109 "m"))
    (setf (slot-value this 'f_n) (PCGameKey.jnew_2 110 "n"))
    (setf (slot-value this 'f_o) (PCGameKey.jnew_2 111 "o"))
    (setf (slot-value this 'f_p) (PCGameKey.jnew_2 112 "p"))
    (setf (slot-value this 'f_q) (PCGameKey.jnew_2 113 "q"))
    (setf (slot-value this 'f_r) (PCGameKey.jnew_2 114 "r"))
    (setf (slot-value this 'f_s) (PCGameKey.jnew_2 115 "s"))
    (setf (slot-value this 'f_t) (PCGameKey.jnew_2 116 "t"))
    (setf (slot-value this 'f_u) (PCGameKey.jnew_2 117 "u"))
    (setf (slot-value this 'f_v) (PCGameKey.jnew_2 118 "v"))
    (setf (slot-value this 'f_w) (PCGameKey.jnew_2 119 "w"))
    (setf (slot-value this 'f_x) (PCGameKey.jnew_2 120 (slot-value (PositionStrings.jm_getInstance_0) 'f_X)))
    (setf (slot-value this 'f_y) (PCGameKey.jnew_2 121 (slot-value (PositionStrings.jm_getInstance_0) 'f_Y)))
    (setf (slot-value this 'f_z) (PCGameKey.jnew_2 122 "z"))
    (setf (slot-value this 'f_ZERO) (PCGameKey.jnew_2 48 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO)))
    (setf (slot-value this 'f_ONE) (PCGameKey.jnew_2 49 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ONE)))
    (setf (slot-value this 'f_TWO) (PCGameKey.jnew_2 50 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_TWO)))
    (setf (slot-value this 'f_THREE) (PCGameKey.jnew_2 51 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_THREE)))
    (setf (slot-value this 'f_FOUR) (PCGameKey.jnew_2 52 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_FOUR)))
    (setf (slot-value this 'f_FIVE) (PCGameKey.jnew_2 53 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_FIVE)))
    (setf (slot-value this 'f_SIX) (PCGameKey.jnew_2 54 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_SIX)))
    (setf (slot-value this 'f_SEVEN) (PCGameKey.jnew_2 55 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_SEVEN)))
    (setf (slot-value this 'f_EIGHT) (PCGameKey.jnew_2 56 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_EIGHT)))
    (setf (slot-value this 'f_NINE) (PCGameKey.jnew_2 57 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_NINE)))
    (setf (slot-value this 'f_DPAD_UP) (PCGameKey.jnew_2 38 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_UP)))
    (setf (slot-value this 'f_DPAD_DOWN) (PCGameKey.jnew_2 40 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_DOWN)))
    (setf (slot-value this 'f_DPAD_LEFT) (PCGameKey.jnew_2 37 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_LEFT)))
    (setf (slot-value this 'f_DPAD_RIGHT) (PCGameKey.jnew_2 39 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_RIGHT)))
    (setf (slot-value this 'f_DPAD_UP2) (JR.lexicalField this 'f_DPAD_UP))
    (setf (slot-value this 'f_DPAD_DOWN2) (JR.lexicalField this 'f_DPAD_DOWN))
    (setf (slot-value this 'f_DPAD_LEFT2) (JR.lexicalField this 'f_DPAD_LEFT))
    (setf (slot-value this 'f_DPAD_RIGHT2) (JR.lexicalField this 'f_DPAD_RIGHT))
    (setf (slot-value this 'f_COMMA) (PCGameKey.jnew_2 44 "COMMA"))
    (setf (slot-value this 'f_SPACE) (PCGameKey.jnew_2 32 "SPACE"))
    (setf (slot-value this 'f_DEL) (PCGameKey.jnew_2 46 "DEL"))
    (setf (slot-value this 'f_STAR) (PCGameKey.jnew_2 42 (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_STAR)))
    (setf (slot-value this 'f_QUESTION) (PCGameKey.jnew_2 47 "?"))
    (setf (slot-value this 'f_PERIOD) (PCGameKey.jnew_2 46 (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD)))
    (setf (slot-value this 'f_ESCAPE) (PCGameKey.jnew_2 27 "Esc"))
    (setf (slot-value this 'f_BACK_SPACE) (PCGameKey.jnew_2 8 "Backspace"))
  this)

    
(defun PCKeyFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PCKeyFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_isSubmission_1) (cl-defgeneric jm_isSubmission_1 (this p1)))
(cl-defmethod jm_isSubmission_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (JR.lexicalField this 'f_ENTER))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isDelete_1) (cl-defgeneric jm_isDelete_1 (this p1)))
(cl-defmethod jm_isDelete_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (JR.lexicalField this 'f_DEL))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isBackSpace_1) (cl-defgeneric jm_isBackSpace_1 (this p1)))
(cl-defmethod jm_isBackSpace_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (JR.lexicalField this 'f_BACK_SPACE))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isUp_1) (cl-defgeneric jm_isUp_1 (this p1)))
(cl-defmethod jm_isUp_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (or (eq l_input (JR.lexicalField this 'f_DPAD_UP)) (eq l_input (JR.lexicalField this 'f_DPAD_UP2)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isDown_1) (cl-defgeneric jm_isDown_1 (this p1)))
(cl-defmethod jm_isDown_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (or (eq l_input (JR.lexicalField this 'f_DPAD_DOWN)) (eq l_input (JR.lexicalField this 'f_DPAD_DOWN2)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isLeft_1) (cl-defgeneric jm_isLeft_1 (this p1)))
(cl-defmethod jm_isLeft_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (or (eq l_input (JR.lexicalField this 'f_DPAD_LEFT)) (eq l_input (JR.lexicalField this 'f_DPAD_LEFT2)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isRight_1) (cl-defgeneric jm_isRight_1 (this p1)))
(cl-defmethod jm_isRight_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (or (eq l_input (JR.lexicalField this 'f_DPAD_RIGHT)) (eq l_input (JR.lexicalField this 'f_DPAD_RIGHT2)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isEnter_1) (cl-defgeneric jm_isEnter_1 (this p1)))
(cl-defmethod jm_isEnter_1 ((this PCKeyFactory) l_input)
  (let ()
    (cl-block jreturn
        (if (eq l_input (JR.lexicalField this 'f_ENTER))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))


(JR.classPackage "PCKeyFactory" "org.allbinary.game.input")

