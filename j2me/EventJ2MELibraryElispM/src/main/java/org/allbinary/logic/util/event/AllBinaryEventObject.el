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
;;;; package org.allbinary.logic.util.event

(defclass AllBinaryEventObject (JObject)
  ((f_source :initform nil)))

(defvar AllBinaryEventObject.jcell_NULL_EVENT :jnone)
(defun AllBinaryEventObject.jstatic_NULL_EVENT ()
  (when (eq AllBinaryEventObject.jcell_NULL_EVENT :jnone) (setq AllBinaryEventObject.jcell_NULL_EVENT nil) (setq AllBinaryEventObject.jcell_NULL_EVENT (AllBinaryEventObject.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
  AllBinaryEventObject.jcell_NULL_EVENT)
(defun AllBinaryEventObject.jset_NULL_EVENT (value) (setq AllBinaryEventObject.jcell_NULL_EVENT value))
(gv-define-simple-setter AllBinaryEventObject.jstatic_NULL_EVENT AllBinaryEventObject.jset_NULL_EVENT)

    
(defun AllBinaryEventObject.jnew_1 (l_anyType)
  (let ((this (make-instance 'AllBinaryEventObject)))
    (AllBinaryEventObject.jinit_1 this l_anyType)
    this))

(defun AllBinaryEventObject.jinit_1 (this l_anyType)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_source) l_anyType)))
  this)

    
(unless (fboundp 'jm_getSource_0) (cl-defgeneric jm_getSource_0 (this)))
(cl-defmethod jm_getSource_0 ((this AllBinaryEventObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_source)))))

    
(unless (fboundp 'jm_setSource_1) (cl-defgeneric jm_setSource_1 (this p1)))
(cl-defmethod jm_setSource_1 ((this AllBinaryEventObject) l_source)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_source) l_source))))


(JR.classPackage "AllBinaryEventObject" "org.allbinary.logic.util.event")

