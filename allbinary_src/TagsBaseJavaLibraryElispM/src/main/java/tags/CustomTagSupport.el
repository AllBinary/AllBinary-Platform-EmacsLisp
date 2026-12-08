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
;;;; package tags

(defclass CustomTagSupport (TagSupport)
  ((f_commonStrings :initform nil)
   (f_tagStrings :initform nil)))

(defun CustomTagSupport.jnew_0 ()
  (let ((this (make-instance 'CustomTagSupport)))
    (CustomTagSupport.jinit_0 this)
    this))

(defun CustomTagSupport.jinit_0 (this)
  (JR.superInit "TagSupport" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_tagStrings) (TagStrings.jm_getInstance_0))
  this)
(JR.inheritStatics "CustomTagSupport" "TagSupport")


(JR.classPackage "CustomTagSupport" "tags")

