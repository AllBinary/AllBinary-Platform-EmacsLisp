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

(defclass SelectRTSLayerVisitorFactoryInterface (JObject)
  ())

(defun SelectRTSLayerVisitorFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'SelectRTSLayerVisitorFactoryInterface)))
    (SelectRTSLayerVisitorFactoryInterface.jinit_0 this)
    this))

(defun SelectRTSLayerVisitorFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this SelectRTSLayerVisitorFactoryInterface) l_selectedRTSLayersPlayerGameInput)
  (JR.throw (JR.newException "AbstractMethodError" "create")))


(JR.classPackage "SelectRTSLayerVisitorFactoryInterface" "org.allbinary.game.input")

