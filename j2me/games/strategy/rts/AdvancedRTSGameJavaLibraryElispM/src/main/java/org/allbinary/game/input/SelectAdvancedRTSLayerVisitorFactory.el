;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.input

(defclass SelectAdvancedRTSLayerVisitorFactory (JObject)
  ())

(JR.registerInterfaces (quote SelectAdvancedRTSLayerVisitorFactory) (quote (SelectRTSLayerVisitorFactoryInterface )))

(defvar SelectAdvancedRTSLayerVisitorFactory.jcell_instance :jnone)
(defun SelectAdvancedRTSLayerVisitorFactory.jstatic_instance ()
  (when (eq SelectAdvancedRTSLayerVisitorFactory.jcell_instance :jnone) (setq SelectAdvancedRTSLayerVisitorFactory.jcell_instance nil) (setq SelectAdvancedRTSLayerVisitorFactory.jcell_instance (SelectAdvancedRTSLayerVisitorFactory.jnew_0)))
  SelectAdvancedRTSLayerVisitorFactory.jcell_instance)
(defun SelectAdvancedRTSLayerVisitorFactory.jset_instance (value) (setq SelectAdvancedRTSLayerVisitorFactory.jcell_instance value))
(gv-define-simple-setter SelectAdvancedRTSLayerVisitorFactory.jstatic_instance SelectAdvancedRTSLayerVisitorFactory.jset_instance)

    
(defun SelectAdvancedRTSLayerVisitorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectAdvancedRTSLayerVisitorFactory.jstatic_instance)))))

    
(defun SelectAdvancedRTSLayerVisitorFactory.jnew_0 ()
  (let ((this (make-instance 'SelectAdvancedRTSLayerVisitorFactory)))
    (SelectAdvancedRTSLayerVisitorFactory.jinit_0 this)
    this))

(defun SelectAdvancedRTSLayerVisitorFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this SelectAdvancedRTSLayerVisitorFactory) l_selectedRTSLayersPlayerGameInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectAdvancedRTSLayerVisitor.jnew_1 l_selectedRTSLayersPlayerGameInput)))))
(JR.inheritStatics "SelectAdvancedRTSLayerVisitorFactory" "SelectRTSLayerVisitorFactoryInterface")


(JR.classPackage "SelectAdvancedRTSLayerVisitorFactory" "org.allbinary.game.input")

