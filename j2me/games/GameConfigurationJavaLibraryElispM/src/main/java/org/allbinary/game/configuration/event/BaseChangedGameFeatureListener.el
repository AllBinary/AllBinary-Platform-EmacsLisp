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
;;;; package org.allbinary.game.configuration.event

(defclass BaseChangedGameFeatureListener (JObject)
  ((f_logUtil :initform nil)
   (f_gameFeatureUtil :initform nil)
   (f_list :initform nil)
   (f_changed :initform nil)))

(JR.registerInterfaces (quote BaseChangedGameFeatureListener) (quote (GameFeatureListenerInterface )))

(defun BaseChangedGameFeatureListener.jnew_0 ()
  (let ((this (make-instance 'BaseChangedGameFeatureListener)))
    (BaseChangedGameFeatureListener.jinit_0 this)
    this))

(defun BaseChangedGameFeatureListener.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureUtil) (GameFeatureUtil.jm_getInstance_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_changed) t)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this BaseChangedGameFeatureListener) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED) this))))

    
(unless (fboundp 'jm_onGameFeatureChange_1) (cl-defgeneric jm_onGameFeatureChange_1 (this p1)))
(cl-defmethod jm_onGameFeatureChange_1 ((this BaseChangedGameFeatureListener) l_gameFeatureEvent)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameFeatureUtil) 'f_GAME_FEATURE_CHANGED)) (jm_getWhatChanged_0 l_gameFeatureEvent))) this (slot-value (JR.lexicalField this 'f_gameFeatureUtil) 'f_ON_GAME_FEATURE_CHANGE))
        (jm_add_1 (JR.lexicalField this 'f_list) (jm_getGameOption_0 l_gameFeatureEvent))
        (jm_setChanged_1 this t))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BaseChangedGameFeatureListener) l_gameFeature)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_gameFeature))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this BaseChangedGameFeatureListener) l_gameFeature)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_gameFeature))))

    
(unless (fboundp 'jm_setChanged_1) (cl-defgeneric jm_setChanged_1 (this p1)))
(cl-defmethod jm_setChanged_1 ((this BaseChangedGameFeatureListener) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_changed) l_initialized)
        (if (not (jm_isChanged_0 this))
            (progn
            (jm_clear_0 (JR.lexicalField this 'f_list)))))))

    
(unless (fboundp 'jm_isChangedFeature_1) (cl-defgeneric jm_isChangedFeature_1 (this p1)))
(cl-defmethod jm_isChangedFeature_1 ((this BaseChangedGameFeatureListener) l_gameFeature)
  (let (l_isChanged l_stringBuffer)
    (cl-block jreturn
        (setf l_isChanged (jm_contains_1 (JR.lexicalField this 'f_list) l_gameFeature))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "GameFeature: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_gameFeature))
        (jm_append_1 l_stringBuffer " isFeature: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isFeature_1 (Features.jm_getInstance_0) l_gameFeature))
        (jm_append_1 l_stringBuffer " isChanged: ")
        (jm_appendboolean_1 l_stringBuffer l_isChanged)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "isChanged")
        (cl-return-from jreturn l_isChanged))))

    
(unless (fboundp 'jm_isChanged_0) (cl-defgeneric jm_isChanged_0 (this)))
(cl-defmethod jm_isChanged_0 ((this BaseChangedGameFeatureListener))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_changed)))))
(JR.inheritStatics "BaseChangedGameFeatureListener" "GameFeatureListenerInterface")


(JR.classPackage "BaseChangedGameFeatureListener" "org.allbinary.game.configuration.event")

