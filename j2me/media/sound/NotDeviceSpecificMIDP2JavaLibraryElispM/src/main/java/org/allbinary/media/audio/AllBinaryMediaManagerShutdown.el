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
;;;; package org.allbinary.media.audio

(defclass AllBinaryMediaManagerShutdown (JObject)
  ())

(defvar AllBinaryMediaManagerShutdown.jcell_instance :jnone)
(defun AllBinaryMediaManagerShutdown.jstatic_instance ()
  (when (eq AllBinaryMediaManagerShutdown.jcell_instance :jnone) (setq AllBinaryMediaManagerShutdown.jcell_instance nil) (setq AllBinaryMediaManagerShutdown.jcell_instance (AllBinaryMediaManagerShutdown.jnew_0)))
  AllBinaryMediaManagerShutdown.jcell_instance)
(defun AllBinaryMediaManagerShutdown.jset_instance (value) (setq AllBinaryMediaManagerShutdown.jcell_instance value))
(gv-define-simple-setter AllBinaryMediaManagerShutdown.jstatic_instance AllBinaryMediaManagerShutdown.jset_instance)

(defun AllBinaryMediaManagerShutdown.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMediaManagerShutdown)))
    (AllBinaryMediaManagerShutdown.jinit_0 this)
    this))

(defun AllBinaryMediaManagerShutdown.jinit_0 (this)
  this)

    
(defun AllBinaryMediaManagerShutdown.jm_shutdown_1 (l_soundsFactoryInterface)
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) (AllBinaryMediaManagerShutdown.jstatic_instance) "shutdown")
        (AllBinaryMediaManager.jm_shutdown_1 l_soundsFactoryInterface))))


(JR.classPackage "AllBinaryMediaManagerShutdown" "org.allbinary.media.audio")

