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

(defclass SmallLongFactory (JObject)
  ((f_NEGATIVE_MAX :initform 0)
   (f_POSITIVE_MAX :initform 0)
   (f_INTEGER_ARRAY :initform nil)
   (f_STRING_ARRAY :initform nil)
   (f_MIN :initform 0)
   (f_lastMin :initform 0)
   (f_lastNegativeMin :initform 0)))

(defvar SmallLongFactory.jcell_instance :jnone)
(defun SmallLongFactory.jstatic_instance ()
  (when (eq SmallLongFactory.jcell_instance :jnone) (setq SmallLongFactory.jcell_instance nil) (setq SmallLongFactory.jcell_instance (SmallLongFactory.jnew_0)))
  SmallLongFactory.jcell_instance)
(defun SmallLongFactory.jset_instance (value) (setq SmallLongFactory.jcell_instance value))
(gv-define-simple-setter SmallLongFactory.jstatic_instance SmallLongFactory.jset_instance)

    
(defun SmallLongFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SmallLongFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_initWithRange_2) (cl-defgeneric jm_initWithRange_2 (this p1 p2)))
(cl-defmethod jm_initWithRange_2 ((this SmallLongFactory) l_value l_negativeValue)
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
(cl-defmethod jm_init_0 ((this SmallLongFactory))
  (let (l_index)
    (cl-block jreturn
        (if (null (aref (JR.lexicalField this 'f_INTEGER_ARRAY) 0))
            (progn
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
                (setf (JR.lexicalField this 'f_lastNegativeMin) (JR.lexicalField this 'f_NEGATIVE_MAX)))))))))

    
(defun SmallLongFactory.jnew_0 ()
  (let ((this (make-instance 'SmallLongFactory)))
    (SmallLongFactory.jinit_0 this)
    this))

(defun SmallLongFactory.jinit_0 (this)
    (setf (slot-value this 'f_NEGATIVE_MAX) 500)
    (setf (slot-value this 'f_POSITIVE_MAX) #x2D1)
    (setf (slot-value this 'f_INTEGER_ARRAY) (JR.newArray nil (JR.i32 (+ (JR.lexicalField this 'f_NEGATIVE_MAX) (JR.lexicalField this 'f_POSITIVE_MAX)))))
    (setf (slot-value this 'f_STRING_ARRAY) (JR.newArray nil (JR.i32 (+ (JR.lexicalField this 'f_NEGATIVE_MAX) (JR.lexicalField this 'f_POSITIVE_MAX)))))
    (setf (slot-value this 'f_MIN) 0)
    (setf (slot-value this 'f_lastMin) 0)
    (setf (slot-value this 'f_lastNegativeMin) 0)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstanceNoThrow_1) (cl-defgeneric jm_getInstanceNoThrow_1 (this p1)))
(cl-defmethod jm_getInstanceNoThrow_1 ((this SmallLongFactory) l_index)
  (let ()
    (cl-block jreturn
        (if (> (JR.i64 (+ l_index (JR.i64 (JR.lexicalField this 'f_NEGATIVE_MAX)))) (JR.i64 (JR.i32 (- (length (JR.lexicalField this 'f_INTEGER_ARRAY)) 1))))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ (JR.i32 (- 1)) (JR.lexicalField this 'f_NEGATIVE_MAX)))))))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_INTEGER_ARRAY) (JR.i32 (+ (JR.i32 l_index) (JR.lexicalField this 'f_NEGATIVE_MAX))))))))

    
(unless (fboundp 'jm_getString_1) (cl-defgeneric jm_getString_1 (this p1)))
(cl-defmethod jm_getString_1 ((this SmallLongFactory) l_index)
  (let (l_i)
    (cl-block jreturn
        (setf l_i (JR.i32 (+ l_index (JR.lexicalField this 'f_NEGATIVE_MAX))))
        (if (null (aref (JR.lexicalField this 'f_STRING_ARRAY) l_i))
            (progn
            (setf (aref (JR.lexicalField this 'f_STRING_ARRAY) l_i) (JR.toString (aref (JR.lexicalField this 'f_INTEGER_ARRAY) l_i)))))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_STRING_ARRAY) l_i)))))


(JR.classPackage "SmallLongFactory" "org.allbinary.logic.math")

