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
;;;; package org.allbinary.logic.math

(defclass PrimitiveLongUtil (JObject)
  ((f_logUtil :initform nil)
   (f_powerOfTen :initform 0)
   (f_maxValue :initform 0)
   (f_maxDigits :initform 0)
   (f_charArray :initform nil)
   (f_currentTotalDigits :initform 0)
   (f_primitiveLongSingleton :initform nil)))

    
(defun PrimitiveLongUtil.jm_createPowerOfTen_1 (l_powerOfTen)
  (let (l_primitiveLongUtil l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_primitiveLongUtil (PrimitiveLongUtil.jnew_2 l_powerOfTen (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
        (if (/= (JR.rem l_powerOfTen 10) 0)
            (progn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) l_primitiveLongUtil (slot-value l_commonStrings 'f_CONSTRUCTOR) (JR.newException "Exception" "Max must be power of 10"))))
        (cl-return-from jreturn l_primitiveLongUtil))))

    
(defun PrimitiveLongUtil.jnew_2 (l_powerOfTen l_unused)
  (let ((this (make-instance 'PrimitiveLongUtil)))
    (PrimitiveLongUtil.jinit_2 this l_powerOfTen l_unused)
    this))

(defun PrimitiveLongUtil.jinit_2 (this l_powerOfTen l_unused)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_primitiveLongSingleton) (PrimitiveLongSingleton.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxDigits) (jm_getTotalDigits_1 (MathUtil.jm_getInstance_0) l_powerOfTen))
        (setf (JR.lexicalField this 'f_powerOfTen) l_powerOfTen)
        (setf (JR.lexicalField this 'f_maxValue) (JR.i32 (- (JR.i32 (* l_powerOfTen 10)) 1)))
        (setf (JR.lexicalField this 'f_charArray) (JR.tagArray "C" (JR.newArray 0 (JR.lexicalField this 'f_maxDigits))))))
  this)

    
(unless (fboundp 'jm_getCharArray_1) (cl-defgeneric jm_getCharArray_1 (this p1)))
(cl-defmethod jm_getCharArray_1 ((this PrimitiveLongUtil) l_value)
  (let (l_index l_div l_lastValue l_digit)
    (cl-block jreturn
        (if (< l_value 10)
            (progn
            (jm_setCurrentTotalDigits_1 this 1)
            (cl-return-from jreturn (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAYS) l_value))))
        (if (> l_value (JR.lexicalField this 'f_maxValue))
            (progn
            (jm_setCurrentTotalDigits_1 this 3)
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_UNK))))
        (setf l_index 0)
        (setf l_div (JR.lexicalField this 'f_powerOfTen))
        (setf l_lastValue 0)
        (cl-block jbreak (while (>= l_div 1)
                (cl-block jcontinue
            (setf l_digit (JR.idiv (JR.i32 (- l_value l_lastValue)) l_div))
            (if (and (>= l_digit 0) (< l_digit 10))
                (progn
                (if (and (= l_digit 0) (= l_index 0))
                    (progn
                    nil)
                    (progn
                    (setf (aref (JR.lexicalField this 'f_charArray) (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (aref (slot-value (JR.lexicalField this 'f_primitiveLongSingleton) 'f_NUMBER_CHAR_ARRAY) l_digit))))
                (setf l_lastValue (JR.i32 (+ l_lastValue (JR.i32 (* l_digit l_div)))))))
            (setf l_div (JR.idiv l_div 10)))))
        (jm_setCurrentTotalDigits_1 this l_index)
        (cl-return-from jreturn (JR.lexicalField this 'f_charArray)))))

    
(unless (fboundp 'jm_setCurrentTotalDigits_1) (cl-defgeneric jm_setCurrentTotalDigits_1 (this p1)))
(cl-defmethod jm_setCurrentTotalDigits_1 ((this PrimitiveLongUtil) l_currentTotalDigits)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentTotalDigits) l_currentTotalDigits))))

    
(unless (fboundp 'jm_getCurrentTotalDigits_0) (cl-defgeneric jm_getCurrentTotalDigits_0 (this)))
(cl-defmethod jm_getCurrentTotalDigits_0 ((this PrimitiveLongUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentTotalDigits)))))

    
(unless (fboundp 'jm_getMaxDigits_0) (cl-defgeneric jm_getMaxDigits_0 (this)))
(cl-defmethod jm_getMaxDigits_0 ((this PrimitiveLongUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxDigits)))))


(JR.classPackage "PrimitiveLongUtil" "org.allbinary.logic.math")

