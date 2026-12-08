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
;;;; package org.allbinary.business.user.commerce.money.payment.types

(defclass BasicPaymentTypeUtil (JObject)
  ((f_paymentTypeVector :initform nil)))

(defvar BasicPaymentTypeUtil.jclinit_state nil)
(defun BasicPaymentTypeUtil.jclinit ()
  (unless BasicPaymentTypeUtil.jclinit_state
    (setf BasicPaymentTypeUtil.jclinit_state t)
    (BasicPaymentTypeUtil.jinitializer))
  nil)

(defvar BasicPaymentTypeUtil.jcell_instance :jnone)
(defun BasicPaymentTypeUtil.jstatic_instance ()
  (BasicPaymentTypeUtil.jclinit)
  (when (eq BasicPaymentTypeUtil.jcell_instance :jnone) (setq BasicPaymentTypeUtil.jcell_instance nil) (setq BasicPaymentTypeUtil.jcell_instance (BasicPaymentTypeUtil.jnew_0)))
  BasicPaymentTypeUtil.jcell_instance)
(defun BasicPaymentTypeUtil.jset_instance (value)
  (BasicPaymentTypeUtil.jclinit) (setq BasicPaymentTypeUtil.jcell_instance value))
(gv-define-simple-setter BasicPaymentTypeUtil.jstatic_instance BasicPaymentTypeUtil.jset_instance)

    
(defun BasicPaymentTypeUtil.jinitializer ()
  (let ()
    (cl-block jreturn nil)))

    
(defun BasicPaymentTypeUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicPaymentTypeUtil.jstatic_instance)))))

    
(defun BasicPaymentTypeUtil.jnew_0 ()
  (BasicPaymentTypeUtil.jclinit)
  (let ((this (make-instance 'BasicPaymentTypeUtil)))
    (BasicPaymentTypeUtil.jinit_0 this)
    this))

(defun BasicPaymentTypeUtil.jinit_0 (this)
    (setf (slot-value this 'f_paymentTypeVector) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BasicPaymentTypeUtil) l_paymentType)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_paymentTypeVector) l_paymentType))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this BasicPaymentTypeUtil) l_paymentTypeString)
  (let (l_size l_paymentType l_i)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_paymentTypeVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_paymentType (jm_get_1 (JR.lexicalField this 'f_paymentTypeVector) l_i))
            (if (= (jm_compareTo_1 (jm_getName_0 l_paymentType) l_paymentTypeString) 0)
                (progn
                (cl-return-from jreturn l_paymentType))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (JR.throw (JR.newException "Exception" (JR.concat "Unknown PaymentType: " l_paymentTypeString))))))

    
(unless (fboundp 'jm_isContain_1) (cl-defgeneric jm_isContain_1 (this p1)))
(cl-defmethod jm_isContain_1 ((this BasicPaymentTypeUtil) l_paymentType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_paymentTypeVector) l_paymentType)))))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this BasicPaymentTypeUtil) l_a_PaymentTypeVector)
  (let (l_diff l_size l_paymentType l_i)
    (cl-block jreturn
        (setf l_diff (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_paymentTypeVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_paymentType (jm_get_1 (JR.lexicalField this 'f_paymentTypeVector) l_i))
            (if (not (jm_contains_1 l_a_PaymentTypeVector l_paymentType))
                (progn
                (jm_add_1 l_diff l_paymentType))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_diff))))


(JR.classPackage "BasicPaymentTypeUtil" "org.allbinary.business.user.commerce.money.payment.types")

