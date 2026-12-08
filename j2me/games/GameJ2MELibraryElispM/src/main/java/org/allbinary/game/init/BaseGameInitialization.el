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
;;;; package org.allbinary.game.init

(defclass BaseGameInitialization (JObject)
  ((f_resourceInitializationArray :initform nil)
   (f_portion :initform 0)
   (f_initialized :initform nil)
   (f_EARLY_RESOURCES :initform 0)
   (f_GAME_RESOURCES :initform 0)
   (f_EARLY_CHANGABLE_RESOURCES :initform 0)
   (f_GAME_CHANGABLE_RESOURCES :initform 0)
   (f_gameInitialized :initform nil)
   (f_allLoaded :initform nil)))

(JR.registerInterfaces (quote BaseGameInitialization) (quote (GameInitializationInterface )))

(defvar BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION :jnone)
(defun BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION ()
  (when (eq BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION :jnone) (setq BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION nil) (setq BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION (BaseGameInitialization.jnew_2 (JR.newArray nil 0) 0)))
  BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION)
(defun BaseGameInitialization.jset_NULL_BASE_GAME_INITIALIZATION (value) (setq BaseGameInitialization.jcell_NULL_BASE_GAME_INITIALIZATION value))
(gv-define-simple-setter BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION BaseGameInitialization.jset_NULL_BASE_GAME_INITIALIZATION)

    
(defun BaseGameInitialization.jnew_2 (l_resourceInitializationArray l_portion)
  (let ((this (make-instance 'BaseGameInitialization)))
    (BaseGameInitialization.jinit_2 this l_resourceInitializationArray l_portion)
    this))

(defun BaseGameInitialization.jinit_2 (this l_resourceInitializationArray l_portion)
    
    
    
    (setf (slot-value this 'f_EARLY_RESOURCES) 0)
    (setf (slot-value this 'f_GAME_RESOURCES) 1)
    (setf (slot-value this 'f_EARLY_CHANGABLE_RESOURCES) 2)
    (setf (slot-value this 'f_GAME_CHANGABLE_RESOURCES) 3)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resourceInitializationArray) l_resourceInitializationArray)
        (setf (JR.lexicalField this 'f_portion) l_portion)))
  this)

    
(unless (fboundp 'jm_initKey_1) (cl-defgeneric jm_initKey_1 (this p1)))
(cl-defmethod jm_initKey_1 ((this BaseGameInitialization) l_portion)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initKeyMapping_2) (cl-defgeneric jm_initKeyMapping_2 (this p1 p2)))
(cl-defmethod jm_initKeyMapping_2 ((this BaseGameInitialization) l_abeClientInformation l_portion)
  (let ()
    (cl-block jreturn
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_INPUT_MAPPING))
            (progn
            (jm_init_1 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)) l_abeClientInformation)
            (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) 50 "Game Keys")
            (jm_remove_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_INPUT_MAPPING)))))))

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this BaseGameInitialization) l_abeClientInformation l_commandListener l_level)
  (let (l_resourceLoadingLevelFactory l_localPortion l_progressCanvas)
    (cl-block jreturn
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (and (not (jm_isInitialized_0 this)) (or (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL))) (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_EARLY)))))
            (progn
            (setf l_localPortion 40)
            (if (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_EARLY)))
                (progn
                (setf l_localPortion 8)))
            (jm_setInitialized_1 this t)
            (jm_initKey_1 this (jm_getPortion_0 this))
            (jm_initKeyMapping_2 this l_abeClientInformation (jm_getPortion_0 this))
            (jm_init_0 (GameKeyEventFactory.jm_getInstance_0))
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_addNormalPortion_2 l_progressCanvas l_localPortion "Game Key Events")
            (jm_init_1 (BasicTouchInputFactory.jm_getInstance_0) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0))))
            (CancelTouchButtonInputFactory.jm_getInstance_0)
            (jm_addNormalPortion_2 l_progressCanvas l_localPortion "Touch Input")
            (jm_init_0 (CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance_0))
            (jm_addNormalPortion_2 l_progressCanvas l_localPortion "Motion Input")
            (GameFeatureImageCacheFactory.jm_init_0)
            (jm_addNormalPortion_2 l_progressCanvas l_localPortion "Image Cache")
            (jm_init_0 (aref (JR.lexicalField this 'f_resourceInitializationArray) (JR.lexicalField this 'f_EARLY_RESOURCES))))))))

    
(unless (fboundp 'jm_resourceInitialization_1) (cl-defgeneric jm_resourceInitialization_1 (this p1)))
(cl-defmethod jm_resourceInitialization_1 ((this BaseGameInitialization) l_level)
  (let (l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (and (jm_resourceAnimationChange_0 this) (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_EARLY))))
            (progn
            (jm_clearResources_0 this)
            (jm_init_0 (aref (JR.lexicalField this 'f_resourceInitializationArray) (JR.lexicalField this 'f_EARLY_CHANGABLE_RESOURCES)))))
        (if (and (jm_resourceAnimationChange_0 this) (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL))))
            (progn
            (if (JR.lexicalField this 'f_allLoaded)
                (progn
                (jm_clearResources_0 this)))
            (if (= (jm_size_0 (jm_getList_0 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))) 0)
                (progn
                (jm_init_0 (aref (JR.lexicalField this 'f_resourceInitializationArray) (JR.lexicalField this 'f_EARLY_CHANGABLE_RESOURCES)))))
            (jm_init_0 (aref (JR.lexicalField this 'f_resourceInitializationArray) (JR.lexicalField this 'f_GAME_CHANGABLE_RESOURCES)))
            (setf (JR.lexicalField this 'f_allLoaded) t))))))

    
(unless (fboundp 'jm_resourceAnimationChange_0) (cl-defgeneric jm_resourceAnimationChange_0 (this)))
(cl-defmethod jm_resourceAnimationChange_0 ((this BaseGameInitialization))
  (let (l_changedGameFeatureListener l_gameConfigurationCentral)
    (cl-block jreturn
        (setf l_changedGameFeatureListener (ChangedGameFeatureListener.jm_getInstance_0))
        (setf l_gameConfigurationCentral (GameConfigurationCentral.jm_getInstance_0))
        (if (jm_isChangedGameConfiguration_1 l_changedGameFeatureListener (slot-value l_gameConfigurationCentral 'f_SCALE))
            (progn
            (cl-return-from jreturn t)))
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_STATIC))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_clearResources_0) (cl-defgeneric jm_clearResources_0 (this)))
(cl-defmethod jm_clearResources_0 ((this BaseGameInitialization))
  (let (l_featuredAnimationInterfaceFactoryInterfaceFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allLoaded) nil)
        (GameFeatureImageCacheFactory.jm_releaseAll_0)
        (setf l_featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))
        (jm_clear_0 l_featuredAnimationInterfaceFactoryInterfaceFactory)
        (jm_clear_0 (FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setGameInitialized_1) (cl-defgeneric jm_setGameInitialized_1 (this p1)))
(cl-defmethod jm_setGameInitialized_1 ((this BaseGameInitialization) l_gameInitialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameInitialized) l_gameInitialized))))

    
(unless (fboundp 'jm_isGameInitialized_0) (cl-defgeneric jm_isGameInitialized_0 (this)))
(cl-defmethod jm_isGameInitialized_0 ((this BaseGameInitialization))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInitialized)))))

    
(unless (fboundp 'jm_getPortion_0) (cl-defgeneric jm_getPortion_0 (this)))
(cl-defmethod jm_getPortion_0 ((this BaseGameInitialization))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_portion)))))

    
(unless (fboundp 'jm_setInitialized_1) (cl-defgeneric jm_setInitialized_1 (this p1)))
(cl-defmethod jm_setInitialized_1 ((this BaseGameInitialization) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initialized) l_initialized))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this BaseGameInitialization))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))
(JR.inheritStatics "BaseGameInitialization" "GameInitializationInterface")


(JR.classPackage "BaseGameInitialization" "org.allbinary.game.init")

