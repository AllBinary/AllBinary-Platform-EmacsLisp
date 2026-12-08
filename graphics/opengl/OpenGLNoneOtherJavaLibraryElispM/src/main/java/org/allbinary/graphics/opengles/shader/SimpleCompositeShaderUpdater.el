;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.opengles.shader

(defclass SimpleCompositeShaderUpdater (CompositeShaderUpdater)
  ())

    
(defun SimpleCompositeShaderUpdater.jnew_4 (l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray)
  (let ((this (make-instance 'SimpleCompositeShaderUpdater)))
    (SimpleCompositeShaderUpdater.jinit_4 this l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray)
    this))

(defun SimpleCompositeShaderUpdater.jinit_4 (this l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompositeShaderUpdater" 4 this l_uniformBlockArray l_uniformArray l_attributeArray l_attributeHandleArray) nil)))
  this)
(JR.inheritStatics "SimpleCompositeShaderUpdater" "CompositeShaderUpdater")


(JR.classPackage "SimpleCompositeShaderUpdater" "org.allbinary.graphics.opengles.shader")

