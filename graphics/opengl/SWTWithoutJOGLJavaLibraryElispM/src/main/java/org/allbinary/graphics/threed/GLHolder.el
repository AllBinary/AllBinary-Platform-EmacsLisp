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
;;;; package org.allbinary.graphics.threed

(defclass GLHolder (JObject)
  ((f_isCreated :initform nil)))

    
(defun GLHolder.jnew_0 ()
  (let ((this (make-instance 'GLHolder)))
    (GLHolder.jinit_0 this)
    this))

(defun GLHolder.jinit_0 (this)
    (setf (slot-value this 'f_isCreated) t)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_runOnSurfaceCreated_1) (cl-defgeneric jm_runOnSurfaceCreated_1 (this p1)))
(cl-defmethod jm_runOnSurfaceCreated_1 ((this GLHolder) l_renderer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_runOnSurfaceChanged_3) (cl-defgeneric jm_runOnSurfaceChanged_3 (this p1 p2 p3)))
(cl-defmethod jm_runOnSurfaceChanged_3 ((this GLHolder) l_renderer l_width l_height)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_run_1) (cl-defgeneric jm_run_1 (this p1)))
(cl-defmethod jm_run_1 ((this GLHolder) l_renderer)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "GLHolder" "org.allbinary.graphics.threed")

