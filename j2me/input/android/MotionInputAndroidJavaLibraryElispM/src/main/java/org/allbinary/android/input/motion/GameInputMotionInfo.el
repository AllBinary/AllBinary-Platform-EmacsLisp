;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2009 AllBinary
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
;;;; package org.allbinary.android.input.motion

(defclass GameInputMotionInfo (JObject)
  ((f_MAX_API :initform 0)
   (f_MAX_POINTERS :initform 0)))

    
(defun GameInputMotionInfo.jnew_2 (l_maxApi l_maxPointers)
  (let ((this (make-instance 'GameInputMotionInfo)))
    (GameInputMotionInfo.jinit_2 this l_maxApi l_maxPointers)
    this))

(defun GameInputMotionInfo.jinit_2 (this l_maxApi l_maxPointers)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_MAX_API) l_maxApi)
        (setf (JR.lexicalField this 'f_MAX_POINTERS) l_maxPointers)))
  this)


(JR.classPackage "GameInputMotionInfo" "org.allbinary.android.input.motion")

