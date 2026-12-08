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
;;;; package org.allbinary.business.user.commerce.money

(defclass Money (JObject)
  ((f_units :initform nil)
   (f_DEFAULT_CURRENCY :initform nil)))

    
(defun Money.jnew_1 (l_money)
  (let ((this (make-instance 'Money)))
    (Money.jinit_1 this l_money)
    this))

(defun Money.jinit_1 (this l_money)
  (JR.overload (list
    (list (function Money.jinit_1__1) (list "?" "L:Money"))
    (list (function Money.jinit_1__2) (list "?" "S"))
    (list (function Money.jinit_1__3) (list "?" "J"))) this l_money))

(defun Money.jinit_1__1 (this l_money)
    
    (setf (slot-value this 'f_DEFAULT_CURRENCY) "USD")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (jm_getUnits_0 l_money))))
  this)

    
(defun Money.jnew_0 ()
  (let ((this (make-instance 'Money)))
    (Money.jinit_0 this)
    this))

(defun Money.jinit_0 (this)
    
    (setf (slot-value this 'f_DEFAULT_CURRENCY) "USD")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) 0)))
  this)

    
(defun Money.jinit_1__2 (this l_usDollarStr)
    
    (setf (slot-value this 'f_DEFAULT_CURRENCY) "USD")
  (let ()
    (cl-block jreturn
        (if (and (not (null l_usDollarStr)) (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) l_usDollarStr))
            (progn
            (setf (JR.lexicalField this 'f_units) (jm_convertUsdToUnits_1 this l_usDollarStr))))))
  this)

    
(defun Money.jinit_1__3 (this l_units)
    
    (setf (slot-value this 'f_DEFAULT_CURRENCY) "USD")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) l_units)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Money))
  (let ()
    (cl-block jreturn
        (if (and (and (not (null (JR.lexicalField this 'f_units))) (> (jm_longValue_0 (JR.lexicalField this 'f_units)) 0)) (< (jm_longValue_0 (JR.lexicalField this 'f_units)) (Long.jstatic_MAX_VALUE)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(JR.defmethod jm_add_1 ((this Money) l_moreMoney)
  (JR.overload (list
    (list (lambda ( l_moreMoney) 
  (let ()
    (cl-block jreturn
        (jm_add_1 this (jm_toString_0 l_moreMoney))))) (list "L:Money"))
    (list (lambda ( l_usDollarStr) 
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (+ (jm_longValue_0 (JR.lexicalField this 'f_units)) (jm_convertUsdToUnits_1 this l_usDollarStr))))))) (list "S"))) l_moreMoney))

    
    
(unless (fboundp 'jm_subtract_1) (cl-defgeneric jm_subtract_1 (this p1)))
(cl-defmethod jm_subtract_1 ((this Money) l_usDollarStr)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (- (jm_longValue_0 (JR.lexicalField this 'f_units)) (jm_convertUsdToUnits_1 this l_usDollarStr)))))))

    
(JR.defmethod jm_multiply_1 ((this Money) l_multiplier)
  (JR.overload (list
    (list (lambda ( l_multiplier) 
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (jm_longValue_0 (* (float (jm_longValue_0 (JR.lexicalField this 'f_units))) (jm_floatValue_0 l_multiplier))))))) (list "L:Float"))
    (list (lambda ( l_multiplier) 
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (* (jm_longValue_0 (JR.lexicalField this 'f_units)) (JR.i64 l_multiplier))))))) (list "I"))) l_multiplier))

    
    
(unless (fboundp 'jm_convertUnitsTo_1) (cl-defgeneric jm_convertUnitsTo_1 (this p1)))
(cl-defmethod jm_convertUnitsTo_1 ((this Money) l_currency)
  (let (l_stringBuffer l_dollar l_cents)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (= (JR.compareTo l_currency (JR.lexicalField this 'f_DEFAULT_CURRENCY)) 0)
            (progn
            (setf l_dollar (JR.ldiv (jm_longValue_0 (JR.lexicalField this 'f_units)) 100))
            (setf l_cents (JR.i64 (- (jm_longValue_0 (JR.lexicalField this 'f_units)) (JR.i64 (* l_dollar 100)))))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_dollar))
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP))
            (if (< l_cents 10)
                (progn
                (jm_append_1 l_stringBuffer (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))))
            (jm_append_1 l_stringBuffer (jm_toString_0 l_cents))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_convertUsdToUnits_1) (cl-defgeneric jm_convertUsdToUnits_1 (this p1)))
(cl-defmethod jm_convertUsdToUnits_1 ((this Money) l_usDollarStr)
  (let (l_localUnit l_index l_stringUtil l_dollarStr l_centsStr)
    (cl-block jreturn
        (setf l_localUnit 0)
        (setf l_index (JR.indexOf l_usDollarStr (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_dollarStr (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf l_centsStr (slot-value l_stringUtil 'f_EMPTY_STRING))
        (if (< l_index 1)
            (progn
            (setf l_dollarStr (JR.newString l_usDollarStr))
            (setf l_centsStr "00"))
            (progn
            (setf l_dollarStr (JR.newString (JR.substring l_usDollarStr 0 l_index)))
            (setf l_centsStr (JR.newString (JR.substring l_usDollarStr (JR.i32 (+ l_index 1)))))))
        (setf l_localUnit (jm_longValue_0 (JR.i64 (* (jm_longValue_0 l_dollarStr) 100))))
        (setf l_localUnit (JR.i64 (+ l_localUnit (jm_longValue_0 l_centsStr))))
        (cl-return-from jreturn l_localUnit))))

    
(unless (fboundp 'jm_getUnits_0) (cl-defgeneric jm_getUnits_0 (this)))
(cl-defmethod jm_getUnits_0 ((this Money))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_longValue_0 (JR.lexicalField this 'f_units))))))

    
(unless (fboundp 'jm_getUnitsLong_0) (cl-defgeneric jm_getUnitsLong_0 (this)))
(cl-defmethod jm_getUnitsLong_0 ((this Money))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_units)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Money))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newString (jm_convertUnitsTo_1 this (JR.lexicalField this 'f_DEFAULT_CURRENCY)))))))


(JR.classPackage "Money" "org.allbinary.business.user.commerce.money")

