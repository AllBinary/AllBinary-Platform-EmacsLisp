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
;;;; package org.allbinary.logic.system.security

(defclass AbCryptUtil (JObject)
  ((f_streamUtil :initform nil)))

(defvar AbCryptUtil.jcell_instance :jnone)
(defun AbCryptUtil.jstatic_instance ()
  (when (eq AbCryptUtil.jcell_instance :jnone) (setq AbCryptUtil.jcell_instance nil) (setq AbCryptUtil.jcell_instance (AbCryptUtil.jnew_0)))
  AbCryptUtil.jcell_instance)
(defun AbCryptUtil.jset_instance (value) (setq AbCryptUtil.jcell_instance value))
(gv-define-simple-setter AbCryptUtil.jstatic_instance AbCryptUtil.jset_instance)

    
(defun AbCryptUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbCryptUtil.jstatic_instance)))))

    
(defun AbCryptUtil.jnew_0 ()
  (let ((this (make-instance 'AbCryptUtil)))
    (AbCryptUtil.jinit_0 this)
    this))

(defun AbCryptUtil.jinit_0 (this)
    (setf (slot-value this 'f_streamUtil) (StreamUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_decrypt_2) (cl-defgeneric jm_decrypt_2 (this p1 p2)))
(cl-defmethod jm_decrypt_2 ((this AbCryptUtil) l_inputStream l_key)
  (let (l_outputStream l_abCrypt)
    (cl-block jreturn
        (setf l_outputStream nil)
        (unwind-protect (progn
            (setf l_outputStream (jm_get_3 (JR.lexicalField this 'f_streamUtil) l_inputStream (ByteArrayOutputStream.jnew_0) (JR.tagArray "B" (JR.newArray 0 16384))))
            (setf l_abCrypt (AbCrypt.jnew_1 (slot-value (KeySpecFactory.jm_getInstance_0) 'f_DESEDE)))
            (jm_init_1 l_abCrypt l_key)
            (cl-return-from jreturn (jm_decrypt_1 l_abCrypt (jm_toByteArray_0 l_outputStream))))
            (progn
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_outputStream)
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_inputStream))))))


(JR.classPackage "AbCryptUtil" "org.allbinary.logic.system.security")

