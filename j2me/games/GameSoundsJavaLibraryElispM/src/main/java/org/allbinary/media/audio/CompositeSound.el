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
;;;; package org.allbinary.media.audio

(defclass CompositeSound (Sound)
  ())

    
(defun CompositeSound.jnew_1 (l_resource)
  (let ((this (make-instance 'CompositeSound)))
    (CompositeSound.jinit_1 this l_resource)
    this))

(defun CompositeSound.jinit_1 (this l_resource)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Sound" 1 this l_resource) nil)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this CompositeSound))
  (let ()
    (cl-block jreturn
        (jm_setPlayerP_1 this (PlayerComposite.jnew_2 (AllBinaryMediaManager.jm_createPlayer_1 (jm_getResource_0 this)) 570)))))
(JR.inheritStatics "CompositeSound" "Sound")


(JR.classPackage "CompositeSound" "org.allbinary.media.audio")

