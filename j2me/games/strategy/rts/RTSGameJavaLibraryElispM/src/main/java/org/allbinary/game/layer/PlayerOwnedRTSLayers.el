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
;;;; package org.allbinary.game.layer

(defclass PlayerOwnedRTSLayers (JObject)
  ((f_rtsLayerList :initform nil)))

(defun PlayerOwnedRTSLayers.jnew_0 ()
  (let ((this (make-instance 'PlayerOwnedRTSLayers)))
    (PlayerOwnedRTSLayers.jinit_0 this)
    this))

(defun PlayerOwnedRTSLayers.jinit_0 (this)
    (setf (slot-value this 'f_rtsLayerList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PlayerOwnedRTSLayers))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "All: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_rtsLayerList)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "PlayerOwnedRTSLayers" "org.allbinary.game.layer")

