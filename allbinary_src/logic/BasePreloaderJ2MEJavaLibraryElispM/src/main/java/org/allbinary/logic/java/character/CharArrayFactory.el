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
;;;; package org.allbinary.logic.java.character

(defclass CharArrayFactory (JObject)
  ((f_zeroCharArray :initform nil)))

(defvar CharArrayFactory.jcell_instance :jnone)
(defun CharArrayFactory.jstatic_instance ()
  (when (eq CharArrayFactory.jcell_instance :jnone) (setq CharArrayFactory.jcell_instance nil) (setq CharArrayFactory.jcell_instance (CharArrayFactory.jnew_0)))
  CharArrayFactory.jcell_instance)
(defun CharArrayFactory.jset_instance (value) (setq CharArrayFactory.jcell_instance value))
(gv-define-simple-setter CharArrayFactory.jstatic_instance CharArrayFactory.jset_instance)

(defun CharArrayFactory.jnew_0 ()
  (let ((this (make-instance 'CharArrayFactory)))
    (CharArrayFactory.jinit_0 this)
    this))

(defun CharArrayFactory.jinit_0 (this)
    (setf (slot-value this 'f_zeroCharArray) (JR.tagArray "C" (JR.newArray 0 0)))
  this)

    
(defun CharArrayFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CharArrayFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getZeroCharArray_0) (cl-defgeneric jm_getZeroCharArray_0 (this)))
(cl-defmethod jm_getZeroCharArray_0 ((this CharArrayFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_zeroCharArray)))))


(JR.classPackage "CharArrayFactory" "org.allbinary.logic.java.character")

