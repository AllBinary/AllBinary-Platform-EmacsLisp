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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)
  ())

    
(defun TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory)))
    (TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
    this))

(defun TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" 1 this "OpenGL TouchButton Animations") nil)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory) l_level)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_initImageCache_2) this (OpenGLImageCacheFactory.jm_getInstance_0) l_level))))

    
(unless (fboundp 'jm_isFeature_0) (cl-defgeneric jm_isFeature_0 (this)))
(cl-defmethod jm_isFeature_0 ((this TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (if (jm_isDefault_1 (Features.jm_getInstance_0) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))
(JR.inheritStatics "TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory" "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.input.motion.button")

