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

(defclass GameInitializationUtil (JObject)
  ((f_EVENT :initform nil)))

(defvar GameInitializationUtil.jcell_instance :jnone)
(defun GameInitializationUtil.jstatic_instance ()
  (when (eq GameInitializationUtil.jcell_instance :jnone) (setq GameInitializationUtil.jcell_instance nil) (setq GameInitializationUtil.jcell_instance (GameInitializationUtil.jnew_0)))
  GameInitializationUtil.jcell_instance)
(defun GameInitializationUtil.jset_instance (value) (setq GameInitializationUtil.jcell_instance value))
(gv-define-simple-setter GameInitializationUtil.jstatic_instance GameInitializationUtil.jset_instance)

(defun GameInitializationUtil.jnew_0 ()
  (let ((this (make-instance 'GameInitializationUtil)))
    (GameInitializationUtil.jinit_0 this)
    this))

(defun GameInitializationUtil.jinit_0 (this)
    (setf (slot-value this 'f_EVENT) (GameInitializedEvent.jnew_1 this))
  this)

    
(unless (fboundp 'jm_initDemo_3) (cl-defgeneric jm_initDemo_3 (this p1 p2 p3)))
(cl-defmethod jm_initDemo_3 ((this GameInitializationUtil) l_abeClientInformation l_canvas l_gameInitializationInterfaceFactoryInterface)
  (let (l_mainFeatureFactory l_gameInitializationInterface l_features l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (setf l_mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value l_mainFeatureFactory 'f_STATIC))
            (progn
            (setf l_gameInitializationInterface (jm_getInstance_0 l_gameInitializationInterfaceFactoryInterface))
            (setf l_features (Features.jm_getInstance_0))
            (if (jm_isFeature_1 l_features (slot-value l_mainFeatureFactory 'f_LOAD_ALL))
                (progn
                (jm_initGame_3 this l_abeClientInformation l_canvas l_gameInitializationInterfaceFactoryInterface))
                (if (jm_isFeature_1 l_features (slot-value l_mainFeatureFactory 'f_LOAD_ONDEMAND))
                (progn
                (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
                (jm_init_3 l_gameInitializationInterface l_abeClientInformation (jm_getCustomCommandListener_0 l_canvas) (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_EARLY)))
                (jm_setResourceLoadingLevel_1 (JR.lexicalField this 'f_EVENT) (slot-value l_resourceLoadingLevelFactory 'f_LOAD_EARLY)))
                (progn
                (JR.throw (JR.newException "Exception" "No Loading Feature Available")))))
            (jm_fireEvent_1 (GameInitializedEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_EVENT)))))))

    
(unless (fboundp 'jm_initGame_3) (cl-defgeneric jm_initGame_3 (this p1 p2 p3)))
(cl-defmethod jm_initGame_3 ((this GameInitializationUtil) l_abeClientInformation l_canvas l_gameInitializationInterfaceFactoryInterface)
  (let (l_gameInitializationInterface l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_STATIC))
            (progn
            (setf l_gameInitializationInterface (jm_getInstance_0 l_gameInitializationInterfaceFactoryInterface))
            (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
            (jm_init_3 l_gameInitializationInterface l_abeClientInformation (jm_getCustomCommandListener_0 l_canvas) (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL)))
            (jm_setResourceLoadingLevel_1 (JR.lexicalField this 'f_EVENT) (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL))
            (jm_fireEvent_1 (GameInitializedEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_EVENT))
            (jm_remove_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_STATIC)))))))

    
(defun GameInitializationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInitializationUtil.jstatic_instance)))))


(JR.classPackage "GameInitializationUtil" "org.allbinary.game.init")

