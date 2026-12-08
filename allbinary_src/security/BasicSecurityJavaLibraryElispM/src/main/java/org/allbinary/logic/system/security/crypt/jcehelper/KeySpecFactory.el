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
;;;; package org.allbinary.logic.system.security.crypt.jcehelper

(defclass KeySpecFactory (JObject)
  ((f_DES :initform nil)
   (f_DESEDE :initform nil)
   (f_BLOWFISH :initform nil)))

(defvar KeySpecFactory.jcell_instance :jnone)
(defun KeySpecFactory.jstatic_instance ()
  (when (eq KeySpecFactory.jcell_instance :jnone) (setq KeySpecFactory.jcell_instance nil) (setq KeySpecFactory.jcell_instance (KeySpecFactory.jnew_0)))
  KeySpecFactory.jcell_instance)
(defun KeySpecFactory.jset_instance (value) (setq KeySpecFactory.jcell_instance value))
(gv-define-simple-setter KeySpecFactory.jstatic_instance KeySpecFactory.jset_instance)

    
(defun KeySpecFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (KeySpecFactory.jstatic_instance)))))

    
(defun KeySpecFactory.jnew_0 ()
  (let ((this (make-instance 'KeySpecFactory)))
    (KeySpecFactory.jinit_0 this)
    this))

(defun KeySpecFactory.jinit_0 (this)
    (setf (slot-value this 'f_DES) "DES")
    (setf (slot-value this 'f_DESEDE) "DESede")
    (setf (slot-value this 'f_BLOWFISH) "Blowfish")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this KeySpecFactory) l_algorithm l_keyData)
  (let (l_tsUtil l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_tsUtil (TsUtil.jm_getInstance_0))
            (if (= (jm_compareTo_2 l_tsUtil l_algorithm (JR.lexicalField this 'f_DES)) 0)
                (progn
                (cl-return-from jreturn (DESKeySpec.jnew_1 l_keyData)))
                (if (= (jm_compareTo_2 l_tsUtil l_algorithm (JR.lexicalField this 'f_DESEDE)) 0)
                (progn
                (cl-return-from jreturn (DESedeKeySpec.jnew_1 l_keyData)))
                (progn
                (JR.throw (JR.newException "RuntimeException")))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "KeySpecFactory" "org.allbinary.logic.system.security.crypt.jcehelper")

