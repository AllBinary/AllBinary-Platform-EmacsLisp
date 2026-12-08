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
;;;; package org.allbinary.business.advertisement

(defclass GameAdStateBase (JObject)
  ((f_adConfigurationP :initform nil)
   (f_advertisementsP :initform nil)
   (f_okayToShowAdsP :initform nil)))

    
(defun GameAdStateBase.jnew_1 (l_adConfiguration)
  (let ((this (make-instance 'GameAdStateBase)))
    (GameAdStateBase.jinit_1 this l_adConfiguration)
    this))

(defun GameAdStateBase.jinit_1 (this l_adConfiguration)
    
    (setf (slot-value this 'f_advertisementsP) (Advertisements.jnew_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_adConfigurationP) l_adConfiguration)))
  this)

    
(unless (fboundp 'jm_initViewArray_1) (cl-defgeneric jm_initViewArray_1 (this p1)))
(cl-defmethod jm_initViewArray_1 ((this GameAdStateBase) l_viewArray)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onStart_1) (cl-defgeneric jm_onStart_1 (this p1)))
(cl-defmethod jm_onStart_1 ((this GameAdStateBase) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_init_0 this))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isShowingAtLocation_1) (cl-defgeneric jm_isShowingAtLocation_1 (this p1)))
(cl-defmethod jm_isShowingAtLocation_1 ((this GameAdStateBase) l_location)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isShowingAt_0) (cl-defgeneric jm_isShowingAt_0 (this)))
(cl-defmethod jm_isShowingAt_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_show_0) (cl-defgeneric jm_show_0 (this)))
(cl-defmethod jm_show_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_hide_0) (cl-defgeneric jm_hide_0 (this)))
(cl-defmethod jm_hide_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameAdStateBase) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_processAdState_2) (cl-defgeneric jm_processAdState_2 (this p1 p2)))
(cl-defmethod jm_processAdState_2 ((this GameAdStateBase) l_gameState l_gameType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processPageAdState_0) (cl-defgeneric jm_processPageAdState_0 (this)))
(cl-defmethod jm_processPageAdState_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_playingAdState_0) (cl-defgeneric jm_playingAdState_0 (this)))
(cl-defmethod jm_playingAdState_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_playingAdStateWH_2) (cl-defgeneric jm_playingAdStateWH_2 (this p1 p2)))
(cl-defmethod jm_playingAdStateWH_2 ((this GameAdStateBase) l_width l_height)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_notPlayingAdState_0) (cl-defgeneric jm_notPlayingAdState_0 (this)))
(cl-defmethod jm_notPlayingAdState_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setGameIsReady_1) (cl-defgeneric jm_setGameIsReady_1 (this p1)))
(cl-defmethod jm_setGameIsReady_1 ((this GameAdStateBase) l_gameIsReady)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isGameIsReady_0) (cl-defgeneric jm_isGameIsReady_0 (this)))
(cl-defmethod jm_isGameIsReady_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getAdvertisements_0) (cl-defgeneric jm_getAdvertisements_0 (this)))
(cl-defmethod jm_getAdvertisements_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_advertisementsP)))))

    
(unless (fboundp 'jm_getAdConfiguration_0) (cl-defgeneric jm_getAdConfiguration_0 (this)))
(cl-defmethod jm_getAdConfiguration_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_adConfigurationP)))))

    
(unless (fboundp 'jm_isOkayToShowPageAd_0) (cl-defgeneric jm_isOkayToShowPageAd_0 (this)))
(cl-defmethod jm_isOkayToShowPageAd_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setOkayToShowAds_1) (cl-defgeneric jm_setOkayToShowAds_1 (this p1)))
(cl-defmethod jm_setOkayToShowAds_1 ((this GameAdStateBase) l_okayToShowAds)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_okayToShowAdsP) l_okayToShowAds))))

    
(unless (fboundp 'jm_isOkayToShowAds_0) (cl-defgeneric jm_isOkayToShowAds_0 (this)))
(cl-defmethod jm_isOkayToShowAds_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_okayToShowAdsP)))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this GameAdStateBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "GameAdStateBase" "org.allbinary.business.advertisement")

