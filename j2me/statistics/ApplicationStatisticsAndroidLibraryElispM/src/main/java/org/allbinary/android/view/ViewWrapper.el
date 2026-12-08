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
;;;; package org.allbinary.android.view

(defclass ViewWrapper (BaseViewWrapper)
  ((f_view :initform nil)))

    
(defun ViewWrapper.jnew_1 (l_view)
  (let ((this (make-instance 'ViewWrapper)))
    (ViewWrapper.jinit_1 this l_view)
    this))

(defun ViewWrapper.jinit_1 (this l_view)
  (JR.superInit "BaseViewWrapper" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_view) l_view)))
  this)

    
(unless (fboundp 'jm_invalidate_0) (cl-defgeneric jm_invalidate_0 (this)))
(cl-defmethod jm_invalidate_0 ((this ViewWrapper))
  (let ()
    (cl-block jreturn
        (jm_invalidate_0 (JR.lexicalField this 'f_view)))))

    
(unless (fboundp 'jm_postInvalidate_0) (cl-defgeneric jm_postInvalidate_0 (this)))
(cl-defmethod jm_postInvalidate_0 ((this ViewWrapper))
  (let ()
    (cl-block jreturn
        (jm_postInvalidate_0 (JR.lexicalField this 'f_view)))))
(JR.inheritStatics "ViewWrapper" "BaseViewWrapper")


(JR.classPackage "ViewWrapper" "org.allbinary.android.view")

