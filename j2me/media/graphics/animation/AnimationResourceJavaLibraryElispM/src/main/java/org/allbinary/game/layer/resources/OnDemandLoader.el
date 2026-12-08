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
;;;; package org.allbinary.game.layer.resources

(defclass OnDemandLoader (JObject)
  ((f_onDemandResourcesFactory :initform nil)
   (f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory :initform nil)
   (f_resourceAnimationInterfaceFactoryInterfaceFactory :initform nil)))

    
(defun OnDemandLoader.jnew_3 (l_onDemandResourcesFactory l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory l_resourceAnimationInterfaceFactoryInterfaceFactory)
  (let ((this (make-instance 'OnDemandLoader)))
    (OnDemandLoader.jinit_3 this l_onDemandResourcesFactory l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory l_resourceAnimationInterfaceFactoryInterfaceFactory)
    this))

(defun OnDemandLoader.jinit_3 (this l_onDemandResourcesFactory l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory l_resourceAnimationInterfaceFactoryInterfaceFactory)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_onDemandResourcesFactory) l_onDemandResourcesFactory)
        (setf (JR.lexicalField this 'f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory) l_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory)
        (setf (JR.lexicalField this 'f_resourceAnimationInterfaceFactoryInterfaceFactory) l_resourceAnimationInterfaceFactoryInterfaceFactory)))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this OnDemandLoader) l_imageCache l_level l_loadingString)
  (let (l_resourceLoadingLevelFactory l_layerPlacementInterfaceBasicArrayListFactoryInterface)
    (cl-block jreturn
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_LOAD_ALL))
            (progn
            (if (jm_isInitialized_0 (JR.lexicalField this 'f_resourceAnimationInterfaceFactoryInterfaceFactory))
                (progn
                (cl-return-from jreturn)))
            (jm_initAll_2 this l_imageCache l_loadingString))
            (if (/= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL)))
            (progn
            (setf l_layerPlacementInterfaceBasicArrayListFactoryInterface (jm_getInstance_1 (JR.lexicalField this 'f_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory) l_level))
            (jm_initLevel_4 this l_layerPlacementInterfaceBasicArrayListFactoryInterface l_imageCache l_level l_loadingString)))))))

    
(unless (fboundp 'jm_initAll_2) (cl-defgeneric jm_initAll_2 (this p1 p2)))
(cl-defmethod jm_initAll_2 ((this OnDemandLoader) l_imageCache l_loadingString)
  (let (l_index l_portion l_onDemandResources l_onDemandIndex)
    (cl-block jreturn
        (setf l_index 0)
        (setf l_portion 120)
        (setf l_onDemandResources nil)
        (progn
            (setf l_onDemandIndex (jm_size_0 (JR.lexicalField this 'f_onDemandResourcesFactory)))
            (cl-block jbreak (while (>= (setf l_onDemandIndex (JR.i32 (- l_onDemandIndex 1))) 0)
                (cl-block jcontinue
            (setf l_onDemandResources (jm_remove_1 (JR.lexicalField this 'f_onDemandResourcesFactory) l_onDemandIndex))
            (if (not (eq l_onDemandResources (OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES)))
                (progn
                (setf l_index (jm_initAt_5 l_onDemandResources l_imageCache (JR.lexicalField this 'f_resourceAnimationInterfaceFactoryInterfaceFactory) l_portion l_loadingString l_index)))))))))))

    
(unless (fboundp 'jm_initLevel_4) (cl-defgeneric jm_initLevel_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_initLevel_4 ((this OnDemandLoader) l_layerPlacementInterfaceBasicArrayListFactoryInterface l_imageCache l_level l_loadingString)
  (let (l_commonStrings l_portion l_index l_onDemandArray l_onDemandResources l_onDemandIndex)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_portion 120)
        (setf l_index 0)
        (setf l_onDemandArray (jm_getOnDemandResources_0 l_layerPlacementInterfaceBasicArrayListFactoryInterface))
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonStrings 'f_START)) (length l_onDemandArray))) this "initLevel")
        (setf l_onDemandResources nil)
        (progn
            (setf l_onDemandIndex (length l_onDemandArray))
            (cl-block jbreak (while (>= (setf l_onDemandIndex (JR.i32 (- l_onDemandIndex 1))) 0)
                (cl-block jcontinue
            (setf l_onDemandResources (jm_remove_1 (JR.lexicalField this 'f_onDemandResourcesFactory) (aref l_onDemandArray l_onDemandIndex)))
            (if (not (eq l_onDemandResources (OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES)))
                (progn
                (setf l_index (jm_initAt_5 l_onDemandResources l_imageCache (JR.lexicalField this 'f_resourceAnimationInterfaceFactoryInterfaceFactory) l_portion l_loadingString l_index)))))))))))


(JR.classPackage "OnDemandLoader" "org.allbinary.game.layer.resources")

