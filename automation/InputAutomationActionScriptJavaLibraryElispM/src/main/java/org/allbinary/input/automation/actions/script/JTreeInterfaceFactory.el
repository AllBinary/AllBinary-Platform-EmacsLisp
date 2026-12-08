;;; -*- lexical-binding: t; -*-
;;;; 
;;;; To change this license header, choose License Headers in Project Properties. 
;;;; To change this template file, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.automation.actions.script

(defclass JTreeInterfaceFactory (JObject)
  ((f_jTreeInterface :initform nil)))

(defvar JTreeInterfaceFactory.jcell_instance :jnone)
(defun JTreeInterfaceFactory.jstatic_instance ()
  (when (eq JTreeInterfaceFactory.jcell_instance :jnone) (setq JTreeInterfaceFactory.jcell_instance nil) (setq JTreeInterfaceFactory.jcell_instance (JTreeInterfaceFactory.jnew_0)))
  JTreeInterfaceFactory.jcell_instance)
(defun JTreeInterfaceFactory.jset_instance (value) (setq JTreeInterfaceFactory.jcell_instance value))
(gv-define-simple-setter JTreeInterfaceFactory.jstatic_instance JTreeInterfaceFactory.jset_instance)

(defun JTreeInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'JTreeInterfaceFactory)))
    (JTreeInterfaceFactory.jinit_0 this)
    this))

(defun JTreeInterfaceFactory.jinit_0 (this)
    
  this)

    
(defun JTreeInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JTreeInterfaceFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this JTreeInterfaceFactory) l_jTreeInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jTreeInterface) l_jTreeInterface))))

    
(unless (fboundp 'jm_getJTreeInterface_0) (cl-defgeneric jm_getJTreeInterface_0 (this)))
(cl-defmethod jm_getJTreeInterface_0 ((this JTreeInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_jTreeInterface)))))


(JR.classPackage "JTreeInterfaceFactory" "org.allbinary.input.automation.actions.script")

