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
;;;; package org.allbinary.graphics.displayable.screen

(defclass ScreenRepaintProcessorFactory (JObject)
  ())

(defvar ScreenRepaintProcessorFactory.jcell_instance :jnone)
(defun ScreenRepaintProcessorFactory.jstatic_instance ()
  (when (eq ScreenRepaintProcessorFactory.jcell_instance :jnone) (setq ScreenRepaintProcessorFactory.jcell_instance nil) (setq ScreenRepaintProcessorFactory.jcell_instance (ScreenRepaintProcessorFactory.jnew_0)))
  ScreenRepaintProcessorFactory.jcell_instance)
(defun ScreenRepaintProcessorFactory.jset_instance (value) (setq ScreenRepaintProcessorFactory.jcell_instance value))
(gv-define-simple-setter ScreenRepaintProcessorFactory.jstatic_instance ScreenRepaintProcessorFactory.jset_instance)

    
(defun ScreenRepaintProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScreenRepaintProcessorFactory.jstatic_instance)))))

    
(defun ScreenRepaintProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'ScreenRepaintProcessorFactory)))
    (ScreenRepaintProcessorFactory.jinit_0 this)
    this))

(defun ScreenRepaintProcessorFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this ScreenRepaintProcessorFactory) l_displayable)
  (let ()
    (cl-block jreturn
        (if (not (J2MEUtil.jm_isJ2ME_0))
            (progn
            (cl-return-from jreturn (ScreenRepaintProcessor.jnew_1 l_displayable)))
            (progn
            (cl-return-from jreturn (Processor.jm_getInstance_0)))))))


(JR.classPackage "ScreenRepaintProcessorFactory" "org.allbinary.graphics.displayable.screen")

