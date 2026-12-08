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
;;;; package org.allbinary.emulator

(defclass InitEmulatorFactory (JObject)
  ((f_initEmulator :initform nil)))

(defvar InitEmulatorFactory.jcell_instance :jnone)
(defun InitEmulatorFactory.jstatic_instance ()
  (when (eq InitEmulatorFactory.jcell_instance :jnone) (setq InitEmulatorFactory.jcell_instance nil) (setq InitEmulatorFactory.jcell_instance (InitEmulatorFactory.jnew_0)))
  InitEmulatorFactory.jcell_instance)
(defun InitEmulatorFactory.jset_instance (value) (setq InitEmulatorFactory.jcell_instance value))
(gv-define-simple-setter InitEmulatorFactory.jstatic_instance InitEmulatorFactory.jset_instance)

(defun InitEmulatorFactory.jnew_0 ()
  (let ((this (make-instance 'InitEmulatorFactory)))
    (InitEmulatorFactory.jinit_0 this)
    this))

(defun InitEmulatorFactory.jinit_0 (this)
    (setf (slot-value this 'f_initEmulator) nil)
  this)

    
(defun InitEmulatorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InitEmulatorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setInitEmulator_1) (cl-defgeneric jm_setInitEmulator_1 (this p1)))
(cl-defmethod jm_setInitEmulator_1 ((this InitEmulatorFactory) l_initEmulator)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initEmulator) l_initEmulator))))

    
(unless (fboundp 'jm_isInitEmulator_0) (cl-defgeneric jm_isInitEmulator_0 (this)))
(cl-defmethod jm_isInitEmulator_0 ((this InitEmulatorFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initEmulator)))))


(JR.classPackage "InitEmulatorFactory" "org.allbinary.emulator")

