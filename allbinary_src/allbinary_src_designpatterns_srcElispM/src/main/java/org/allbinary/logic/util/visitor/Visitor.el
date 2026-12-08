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
;;;; package org.allbinary.logic.util.visitor

(defclass Visitor (JObject)
  ((f_nullUtil :initform nil)))

(JR.registerInterfaces (quote Visitor) (quote (VisitorInterface )))

(defvar Visitor.jcell_instance :jnone)
(defun Visitor.jstatic_instance ()
  (when (eq Visitor.jcell_instance :jnone) (setq Visitor.jcell_instance nil) (setq Visitor.jcell_instance (Visitor.jnew_0)))
  Visitor.jcell_instance)
(defun Visitor.jset_instance (value) (setq Visitor.jcell_instance value))
(gv-define-simple-setter Visitor.jstatic_instance Visitor.jset_instance)

(defun Visitor.jnew_0 ()
  (let ((this (make-instance 'Visitor)))
    (Visitor.jinit_0 this)
    this))

(defun Visitor.jinit_0 (this)
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this Visitor) l_anyType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT)))))

    
(defun Visitor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Visitor.jstatic_instance)))))
(JR.inheritStatics "Visitor" "VisitorInterface")


(JR.classPackage "Visitor" "org.allbinary.logic.util.visitor")

