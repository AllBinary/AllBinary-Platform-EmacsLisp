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

(defclass TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ())

    
(defun TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jm_createFactory_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew_1 "TouchButton Animations")))))

    
(defun TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jnew_1 (l_name)
  (let ((this (make-instance 'TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)))
    (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1 this l_name)
    this))

(defun TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_1 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this l_name (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0))) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) l_level)
  (let ()
    (cl-block jreturn
        (jm_initImageCache_2 this (ImageCacheFactory.jm_getInstance_0) l_level))))

    
(unless (fboundp 'jm_initImageCache_2) (cl-defgeneric jm_initImageCache_2 (this p1 p2)))
(cl-defmethod jm_initImageCache_2 ((this TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) l_imageCache l_level)
  (if (or (and l_imageCache (with-no-warnings (cl-next-method-p)) (cl-find-class 'ImageCache) (not (JR.instanceOf l_imageCache 'ImageCache)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (cl-return-from jreturn)))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this l_level)))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (cl-defgeneric jm_isLoadingLevel_1 (this p1)))
(cl-defmethod jm_isLoadingLevel_1 ((this TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) l_level)
  (let (l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_TOUCH)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_isLoadingLevel_1) this l_level)))))))

    
(unless (fboundp 'jm_isFeature_0) (cl-defgeneric jm_isFeature_0 (this)))
(cl-defmethod jm_isFeature_0 ((this TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory))
  (let ()
    (cl-block jreturn
        (if (not (jm_isDefault_1 (Features.jm_getInstance_0) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))
(JR.inheritStatics "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.input.motion.button")

