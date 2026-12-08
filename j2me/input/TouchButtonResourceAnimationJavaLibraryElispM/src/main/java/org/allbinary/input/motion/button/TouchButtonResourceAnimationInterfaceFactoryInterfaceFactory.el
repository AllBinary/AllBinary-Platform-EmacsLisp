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
  (let (l_portion l_loadingString l_index l_progressCanvas l_touchButtonBlankResource l_touchButtonGenericActionResource l_touchButtonStartResource l_touchButtonUpResource l_touchButtonDownResource l_touchButtonTurnLeftResource l_touchButtonTurnRightResource l_touchButtonStrafeLeftResource l_touchButtonStrafeRightResource l_touchButtonBlankResourceImage l_touchButtonGenericActionResourceImage l_touchButtonStartResourceImage l_touchButtonUpResourceImage l_touchButtonDownResourceImage l_touchButtonTurnLeftResourceImage l_touchButtonTurnRightResourceImage l_touchButtonStrafeLeftResourceImage l_touchButtonStrafeRightResourceImage l_nullAnimationFactory l_imageCompleteUtil l_touchButtonStartHintResource)
    (cl-block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (cl-return-from jreturn)))
        (setf l_portion 140)
        (setf l_loadingString (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_toString_0 this)) " Loading: ")))
        (setf l_index 0)
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (setf l_touchButtonBlankResource (TouchButtonBlankResource.jm_getInstance_0))
        (setf l_touchButtonGenericActionResource (TouchButtonGenericActionResource.jm_getInstance_0))
        (setf l_touchButtonStartResource (TouchButtonStartResource.jm_getInstance_0))
        (setf l_touchButtonUpResource (TouchButtonUpResource.jm_getInstance_0))
        (setf l_touchButtonDownResource (TouchButtonDownResource.jm_getInstance_0))
        (setf l_touchButtonTurnLeftResource (TouchButtonTurnLeftResource.jm_getInstance_0))
        (setf l_touchButtonTurnRightResource (TouchButtonTurnRightResource.jm_getInstance_0))
        (setf l_touchButtonStrafeLeftResource (TouchButtonStrafeLeftResource.jm_getInstance_0))
        (setf l_touchButtonStrafeRightResource (TouchButtonStrafeRightResource.jm_getInstance_0))
        (setf l_touchButtonBlankResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonBlankResource 'f_RESOURCE)))
        (setf l_touchButtonGenericActionResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonGenericActionResource 'f_RESOURCE)))
        (setf l_touchButtonStartResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonStartResource 'f_RESOURCE)))
        (setf l_touchButtonUpResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonUpResource 'f_RESOURCE)))
        (setf l_touchButtonDownResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonDownResource 'f_RESOURCE)))
        (setf l_touchButtonTurnLeftResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonTurnLeftResource 'f_RESOURCE)))
        (setf l_touchButtonTurnRightResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonTurnRightResource 'f_RESOURCE)))
        (setf l_touchButtonStrafeLeftResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonStrafeLeftResource 'f_RESOURCE)))
        (setf l_touchButtonStrafeRightResourceImage (jm_getWithKey_1 l_imageCache (slot-value l_touchButtonStrafeRightResource 'f_RESOURCE)))
        (setf l_nullAnimationFactory (NullAnimationFactory.jm_getFactoryInstance_0))
        (if (jm_isOverScan_0 (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
            (progn
            (jm_getWithKey_1 l_imageCache (slot-value (TouchButtonStartResource.jm_getInstance_0) 'f_HINT))))
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (setf l_imageCompleteUtil (ImageCompleteUtil.jm_getInstance_0))
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonBlankResourceImage (slot-value l_touchButtonBlankResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonBlankResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonBlankResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonBlankResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonGenericActionResourceImage (slot-value l_touchButtonGenericActionResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonGenericActionResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonGenericActionResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonGenericActionResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonStartResourceImage (slot-value l_touchButtonStartResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonStartResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonStartResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonUpResourceImage (slot-value l_touchButtonUpResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonUpResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonUpResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonUpResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonDownResourceImage (slot-value l_touchButtonDownResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonDownResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonDownResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonDownResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonTurnLeftResourceImage (slot-value l_touchButtonTurnLeftResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonTurnLeftResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonTurnLeftResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonTurnLeftResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonTurnRightResourceImage (slot-value l_touchButtonTurnRightResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonTurnRightResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonTurnRightResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonTurnRightResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonStrafeLeftResourceImage (slot-value l_touchButtonStrafeLeftResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonStrafeLeftResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonStrafeLeftResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonStrafeLeftResource 'f_HINT) l_nullAnimationFactory)
        (jm_addPortion_3 l_progressCanvas l_portion l_loadingString (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))))
        (jm_waitForImage_2 l_imageCompleteUtil l_touchButtonStrafeRightResourceImage (slot-value l_touchButtonStrafeRightResource 'f_RESOURCE))
        (jm_add_2 this (slot-value l_touchButtonStrafeRightResource 'f_RESOURCE) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonStrafeRightResourceImage (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_add_2 this (slot-value l_touchButtonStrafeRightResource 'f_HINT) l_nullAnimationFactory)
        (if (jm_isOverScan_0 (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
            (progn
            (setf l_touchButtonStartHintResource (jm_getWithKey_1 l_imageCache (slot-value (TouchButtonStartResource.jm_getInstance_0) 'f_HINT)))
            (jm_add_2 this (slot-value l_touchButtonStartResource 'f_HINT) (OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 l_touchButtonStartHintResource (AnimationBehaviorFactory.jm_getInstance_0))))
            (progn
            (jm_add_2 this (slot-value l_touchButtonStartResource 'f_HINT) l_nullAnimationFactory)))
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

