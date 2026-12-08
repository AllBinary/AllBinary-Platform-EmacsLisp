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
;;;; package org.allbinary.device

(defclass LoadTextures (JObject)
  ())

(defun LoadTextures.jnew_0 ()
  (let ((this (make-instance 'LoadTextures)))
    (LoadTextures.jinit_0 this)
    this))

(defun LoadTextures.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_load_1) (cl-defgeneric jm_load_1 (this p1)))
(cl-defmethod jm_load_1 ((this LoadTextures) l_gl)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "LoadTextures" "org.allbinary.device")

