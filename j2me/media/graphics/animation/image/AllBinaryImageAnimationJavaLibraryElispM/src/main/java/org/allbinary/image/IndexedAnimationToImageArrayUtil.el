;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.image

(defclass IndexedAnimationToImageArrayUtil (JObject)
  ())

(defun IndexedAnimationToImageArrayUtil.jnew_0 ()
  (let ((this (make-instance 'IndexedAnimationToImageArrayUtil)))
    (IndexedAnimationToImageArrayUtil.jinit_0 this)
    this))

(defun IndexedAnimationToImageArrayUtil.jinit_0 (this)
  this)

    
(defun IndexedAnimationToImageArrayUtil.jm_getInstance_3 (l_width l_height l_sequentialAnimationInterface)
  (let (l_size l_imageArray l_index)
    (cl-block jreturn
        (setf l_size (jm_getAnimationSize_0 l_sequentialAnimationInterface))
        (setf l_imageArray (JR.newArray nil l_size))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_setFrame_1 l_sequentialAnimationInterface l_index)
            (setf (aref l_imageArray l_index) (jm_getInstanceWH_3 (AnimationFrameToImageUtil.jm_getInstance_0) l_width l_height l_sequentialAnimationInterface)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_imageArray))))


(JR.classPackage "IndexedAnimationToImageArrayUtil" "org.allbinary.image")

