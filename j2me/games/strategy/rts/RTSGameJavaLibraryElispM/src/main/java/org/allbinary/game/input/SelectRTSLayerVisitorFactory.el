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
;;;; package org.allbinary.game.input

(defclass SelectRTSLayerVisitorFactory (JObject)
  ())

(JR.registerInterfaces (quote SelectRTSLayerVisitorFactory) (quote (SelectRTSLayerVisitorFactoryInterface )))

(defvar SelectRTSLayerVisitorFactory.jcell_instance :jnone)
(defun SelectRTSLayerVisitorFactory.jstatic_instance ()
  (when (eq SelectRTSLayerVisitorFactory.jcell_instance :jnone) (setq SelectRTSLayerVisitorFactory.jcell_instance nil) (setq SelectRTSLayerVisitorFactory.jcell_instance (SelectRTSLayerVisitorFactory.jnew_0)))
  SelectRTSLayerVisitorFactory.jcell_instance)
(defun SelectRTSLayerVisitorFactory.jset_instance (value) (setq SelectRTSLayerVisitorFactory.jcell_instance value))
(gv-define-simple-setter SelectRTSLayerVisitorFactory.jstatic_instance SelectRTSLayerVisitorFactory.jset_instance)

    
(defun SelectRTSLayerVisitorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectRTSLayerVisitorFactory.jstatic_instance)))))

    
(defun SelectRTSLayerVisitorFactory.jnew_0 ()
  (let ((this (make-instance 'SelectRTSLayerVisitorFactory)))
    (SelectRTSLayerVisitorFactory.jinit_0 this)
    this))

(defun SelectRTSLayerVisitorFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this SelectRTSLayerVisitorFactory) l_selectedRTSLayersPlayerGameInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SelectRTSLayerVisitor.jnew_0)))))
(JR.inheritStatics "SelectRTSLayerVisitorFactory" "SelectRTSLayerVisitorFactoryInterface")


(JR.classPackage "SelectRTSLayerVisitorFactory" "org.allbinary.game.input")

