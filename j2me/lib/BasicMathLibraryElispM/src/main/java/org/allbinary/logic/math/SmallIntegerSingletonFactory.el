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

(defclass SmallIntegerSingletonFactory (JObject)
  ((f_NEGATIVE_MAX :initform 0)
   (f_POSITIVE_MAX :initform 0)
   (f_INTEGER_ARRAY :initform nil)
   (f_STRING_ARRAY :initform nil)
   (f_MIN :initform 0)
   (f_lastMin :initform 0)
   (f_lastNegativeMin :initform 0)))

(defvar SmallIntegerSingletonFactory.jcell_instance :jnone)
(defun SmallIntegerSingletonFactory.jstatic_instance ()
  (when (eq SmallIntegerSingletonFactory.jcell_instance :jnone) (setq SmallIntegerSingletonFactory.jcell_instance nil) (setq SmallIntegerSingletonFactory.jcell_instance (SmallIntegerSingletonFactory.jnew_0)))
  SmallIntegerSingletonFactory.jcell_instance)
(defun SmallIntegerSingletonFactory.jset_instance (value) (setq SmallIntegerSingletonFactory.jcell_instance value))
(gv-define-simple-setter SmallIntegerSingletonFactory.jstatic_instance SmallIntegerSingletonFactory.jset_instance)

    
(defun SmallIntegerSingletonFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SmallIntegerSingletonFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getMin_0) (cl-defgeneric jm_getMin_0 (this)))
(cl-defmethod jm_getMin_0 ((this SmallIntegerSingletonFactory))
  (let (l_minAllowed l_logUtil)
    (cl-block jreturn
        (setf l_minAllowed (jm_getMinAllowed_0 this))
        (if (<= (JR.lexicalField this 'f_MIN) l_minAllowed)
            (progn
            (if (J2MEUtil.jm_isJ2ME_0)
                (progn
                nil)
                (if (AndroidUtil.jm_isAndroid_0)
                (progn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Android InputFactory was initialized before GameMidlet: ") (JR.lexicalField this 'f_MIN))) this "getMin")
                (jm_initWithRange_2 this #x291 6))
                (progn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ") (JR.lexicalField this 'f_MIN))) this "getMin")
                (jm_initWithRange_2 this #x2D0 6))))))
        (if (<= (JR.lexicalField this 'f_MIN) l_minAllowed)
            (progn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_put_4 l_logUtil "This means you loaded the InputFactory before determining the platform input size requirements." this "getMin" (JR.newException "Exception"))))
        (cl-return-from jreturn (JR.lexicalField this 'f_MIN)))))

    
(unless (fboundp 'jm_getMinAllowed_0) (cl-defgeneric jm_getMinAllowed_0 (this)))
(cl-defmethod jm_getMinAllowed_0 ((this SmallIntegerSingletonFactory))
  (let ()
    (cl-block jreturn
        (if (J2MEUtil.jm_isJ2ME_0)
            (progn
            (cl-return-from jreturn 0))
            (progn
            (if (AndroidUtil.jm_isAndroid_0)
                (progn
                (cl-return-from jreturn #x101))
                (progn
                (cl-return-from jreturn 23))))))))

    
(unless (fboundp 'jm_initWithRange_2) (cl-defgeneric jm_initWithRange_2 (this p1 p2)))
(cl-defmethod jm_initWithRange_2 ((this SmallIntegerSingletonFactory) l_value l_negativeValue)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- l_value 1)))
            (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_lastMin))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX)))) l_index))
                (setf l_index (JR.i32 (- l_index 1))))))
        (progn
            (setf l_index (JR.i32 (- l_negativeValue 1)))
            (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_lastNegativeMin))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_INTEGER_ARRAY) l_index) (JR.i32 (- l_index))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (if (< (JR.lexicalField this 'f_lastMin) l_value)
            (progn
            (setf (JR.lexicalField this 'f_lastMin) l_value)
            (setf (JR.lexicalField this 'f_MIN) l_value)))
        (if (< (JR.lexicalField this 'f_lastNegativeMin) l_negativeValue)
            (progn
            (setf (JR.lexicalField this 'f_lastNegativeMin) l_negativeValue))))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this SmallIntegerSingletonFactory))
  (let (l_index)
    (cl-block jreturn
        (if (or (< (JR.lexicalField this 'f_lastMin) (JR.lexicalField this 'f_POSITIVE_MAX)) (< (JR.lexicalField this 'f_lastNegativeMin) (JR.lexicalField this 'f_NEGATIVE_MAX)))
            (progn
            (progn
                (setf l_index (JR.i32 (- (JR.lexicalField this 'f_POSITIVE_MAX) 1)))
                (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_lastMin))
                    (cl-block jcontinue
                (setf (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX)))) l_index))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (progn
                (setf l_index (JR.i32 (- (JR.lexicalField this 'f_NEGATIVE_MAX) 1)))
                (cl-block jbreak (while (>= l_index (JR.lexicalField this 'f_lastNegativeMin))
                    (cl-block jcontinue
                (setf (aref (JR.lexicalField this 'f_INTEGER_ARRAY) l_index) (JR.i32 (- l_index))))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (setf (JR.lexicalField this 'f_lastMin) (JR.lexicalField this 'f_POSITIVE_MAX))
            (setf (JR.lexicalField this 'f_MIN) (JR.lexicalField this 'f_lastMin))
            (setf (JR.lexicalField this 'f_lastNegativeMin) (JR.lexicalField this 'f_NEGATIVE_MAX)))))))

    
(defun SmallIntegerSingletonFactory.jnew_0 ()
  (let ((this (make-instance 'SmallIntegerSingletonFactory)))
    (SmallIntegerSingletonFactory.jinit_0 this)
    this))

(defun SmallIntegerSingletonFactory.jinit_0 (this)
    (setf (slot-value this 'f_NEGATIVE_MAX) 500)
    (setf (slot-value this 'f_POSITIVE_MAX) #x2D1)
    (setf (slot-value this 'f_INTEGER_ARRAY) (JR.newArray nil (JR.i32 (+ (JR.lexicalField this 'f_NEGATIVE_MAX) (JR.lexicalField this 'f_POSITIVE_MAX)))))
    (setf (slot-value this 'f_STRING_ARRAY) (JR.newArray nil (JR.i32 (+ (JR.lexicalField this 'f_NEGATIVE_MAX) (JR.lexicalField this 'f_POSITIVE_MAX)))))
    (setf (slot-value this 'f_MIN) 0)
    (setf (slot-value this 'f_lastMin) 0)
    (setf (slot-value this 'f_lastNegativeMin) 0)
  (let ()
    (cl-block jreturn
        (jm_initWithRange_2 this 23 0)))
  this)

    
(unless (fboundp 'jm_getAt_1) (cl-defgeneric jm_getAt_1 (this p1)))
(cl-defmethod jm_getAt_1 ((this SmallIntegerSingletonFactory) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX))))))))

    
(unless (fboundp 'jm_getAtNoThrow_1) (cl-defgeneric jm_getAtNoThrow_1 (this p1)))
(cl-defmethod jm_getAtNoThrow_1 ((this SmallIntegerSingletonFactory) l_index)
  (let ()
    (cl-block jreturn
        (if (> (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX))) (JR.i32 (- (length (JR.lexicalField this 'f_INTEGER_ARRAY)) 1)))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ (JR.i32 (- 1)) (JR.lexicalField this 'f_NEGATIVE_MAX)))))))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX))))))))

    
(unless (fboundp 'jm_createInstance_1) (cl-defgeneric jm_createInstance_1 (this p1)))
(cl-defmethod jm_createInstance_1 ((this SmallIntegerSingletonFactory) l_index)
  (let (l_integer)
    (cl-block jreturn
        (setf l_integer (jm_getAt_1 this l_index))
        (if (null l_integer)
            (progn
            (setf l_integer l_index)))
        (cl-return-from jreturn l_integer))))

    
(unless (fboundp 'jm_getString_1) (cl-defgeneric jm_getString_1 (this p1)))
(cl-defmethod jm_getString_1 ((this SmallIntegerSingletonFactory) l_index)
  (let (l_i)
    (cl-block jreturn
        (setf l_i (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX))))
        (if (null (aref (JR.lexicalField this 'f_STRING_ARRAY) l_i))
            (progn
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) l_i) (JR.toString (aref (JR.lexicalField this 'f_INTEGER_ARRAY) l_i)))))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_STRING_ARRAY) l_i)))))


(JR.classPackage "SmallIntegerSingletonFactory" "org.allbinary.logic.math")

