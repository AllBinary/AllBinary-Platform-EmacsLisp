;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary

(defclass PostGameCommandFactory (JObject)
  ())

(defvar PostGameCommandFactory.jcell_instance :jnone)
(defun PostGameCommandFactory.jstatic_instance ()
  (when (eq PostGameCommandFactory.jcell_instance :jnone) (setq PostGameCommandFactory.jcell_instance nil) (setq PostGameCommandFactory.jcell_instance (PostGameCommandFactory.jnew_0)))
  PostGameCommandFactory.jcell_instance)
(defun PostGameCommandFactory.jset_instance (value) (setq PostGameCommandFactory.jcell_instance value))
(gv-define-simple-setter PostGameCommandFactory.jstatic_instance PostGameCommandFactory.jset_instance)

(defun PostGameCommandFactory.jnew_0 ()
  (let ((this (make-instance 'PostGameCommandFactory)))
    (PostGameCommandFactory.jinit_0 this)
    this))

(defun PostGameCommandFactory.jinit_0 (this)
  this)

    
(defun PostGameCommandFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PostGameCommandFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_addCommands_1) (cl-defgeneric jm_addCommands_1 (this p1)))
(cl-defmethod jm_addCommands_1 ((this PostGameCommandFactory) l_canvas)
  (let (l_operatingSystemInterface l_gameCommandsFactory)
    (cl-block jreturn
        (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (if (not (jm_isOverScan_0 l_operatingSystemInterface))
            (progn
            (jm_addCommand_1 l_canvas (slot-value l_gameCommandsFactory 'f_TOGGLE_KEYBOARD))))
        (jm_addCommands_1 (MultiPlayerGameFeatureFactory.jm_getInstance_0) l_canvas))))


(JR.classPackage "PostGameCommandFactory" "org.allbinary")

