;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input.form

(defclass NullRTSFormInputFactory (JObject)
  ())

(defvar NullRTSFormInputFactory.jcell_SINGLETON :jnone)
(defun NullRTSFormInputFactory.jstatic_SINGLETON ()
  (when (eq NullRTSFormInputFactory.jcell_SINGLETON :jnone) (setq NullRTSFormInputFactory.jcell_SINGLETON nil) (setq NullRTSFormInputFactory.jcell_SINGLETON (RTSFormInput.jnew_1 (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY))))
  NullRTSFormInputFactory.jcell_SINGLETON)
(defun NullRTSFormInputFactory.jset_SINGLETON (value) (setq NullRTSFormInputFactory.jcell_SINGLETON value))
(gv-define-simple-setter NullRTSFormInputFactory.jstatic_SINGLETON NullRTSFormInputFactory.jset_SINGLETON)

(defun NullRTSFormInputFactory.jnew_0 ()
  (let ((this (make-instance 'NullRTSFormInputFactory)))
    (NullRTSFormInputFactory.jinit_0 this)
    this))

(defun NullRTSFormInputFactory.jinit_0 (this)
  this)

    
(defun NullRTSFormInputFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRTSFormInputFactory.jstatic_SINGLETON)))))


(JR.classPackage "NullRTSFormInputFactory" "org.allbinary.game.input.form")

