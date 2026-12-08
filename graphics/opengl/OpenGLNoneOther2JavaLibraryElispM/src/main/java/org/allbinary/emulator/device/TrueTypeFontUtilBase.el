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
;;;; package org.allbinary.emulator.device

(defclass TrueTypeFontUtilBase (JObject)
  ())

    
(defun TrueTypeFontUtilBase.jnew_1 (l_scale)
  (let ((this (make-instance 'TrueTypeFontUtilBase)))
    (TrueTypeFontUtilBase.jinit_1 this l_scale)
    this))

(defun TrueTypeFontUtilBase.jinit_1 (this l_scale)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getAsTextureSize_1) (cl-defgeneric jm_getAsTextureSize_1 (this p1)))
(cl-defmethod jm_getAsTextureSize_1 ((this TrueTypeFontUtilBase) l_textureSize)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getCellSize_1) (cl-defgeneric jm_getCellSize_1 (this p1)))
(cl-defmethod jm_getCellSize_1 ((this TrueTypeFontUtilBase) l_cellSize)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))


(JR.classPackage "TrueTypeFontUtilBase" "org.allbinary.emulator.device")

