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
;;;; package org.allbinary.game.configuration.feature

(defclass GameFeatureItemStateListener (JObject)
  ((f_logUtil :initform nil)
   (f_gameOptionsForm :initform nil)))

(JR.registerInterfaces (quote GameFeatureItemStateListener) (quote (ItemStateListener )))

(defvar GameFeatureItemStateListener.jcell_toggleList :jnone)
(defun GameFeatureItemStateListener.jstatic_toggleList ()
  (when (eq GameFeatureItemStateListener.jcell_toggleList :jnone) (setq GameFeatureItemStateListener.jcell_toggleList nil) (setq GameFeatureItemStateListener.jcell_toggleList (BasicArrayListD.jnew_0)))
  GameFeatureItemStateListener.jcell_toggleList)
(defun GameFeatureItemStateListener.jset_toggleList (value) (setq GameFeatureItemStateListener.jcell_toggleList value))
(gv-define-simple-setter GameFeatureItemStateListener.jstatic_toggleList GameFeatureItemStateListener.jset_toggleList)

    
(defun GameFeatureItemStateListener.jnew_1 (l_gameOptionsForm)
  (let ((this (make-instance 'GameFeatureItemStateListener)))
    (GameFeatureItemStateListener.jinit_1 this l_gameOptionsForm)
    this))

(defun GameFeatureItemStateListener.jinit_1 (this l_gameOptionsForm)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_gameFeatureFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameOptionsForm) l_gameOptionsForm)
        (setf l_gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_DAMAGE_FLOATERS))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_DROPPED_ITEMS))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_GAME_INPUT_LAYER_PROCESSOR))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_HEALTH_BARS))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_SOUND))
        (GameFeatureItemStateListener.jm_add_1 (slot-value l_gameFeatureFactory 'f_TICKABLE_LAYER_PROCESSOR))))
  this)

    
(defun GameFeatureItemStateListener.jm_add_1 (l_gameFeature)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (GameFeatureItemStateListener.jstatic_toggleList) l_gameFeature))
            (progn
            (jm_add_1 (GameFeatureItemStateListener.jstatic_toggleList) l_gameFeature))))))

    
(unless (fboundp 'jm_itemStateChanged_1) (cl-defgeneric jm_itemStateChanged_1 (this p1)))
(cl-defmethod jm_itemStateChanged_1 ((this GameFeatureItemStateListener) l_item)
  (let (l_itemLabel l_gameFeatureUtil l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_itemLabel (jm_getLabel_0 l_item))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_ITEM_LABEL)) l_itemLabel)) this "itemStateChanged")
            (if (JR.instanceOf l_item 'GameConfigurationGauge)
                (progn
                (jm_change_2 (GameConfigurationUtil.jm_getInstance_0) (JR.lexicalField this 'f_gameOptionsForm) l_item))
                (if (JR.instanceOf l_item 'ChoiceGroup)
                (progn
                (setf l_gameFeatureUtil (GameFeatureUtil.jm_getInstance_0))
                (if (jm_isExclusive_1 l_gameFeatureUtil l_itemLabel)
                    (progn
                    (jm_updateExclusiveForChoiceGroup_1 l_gameFeatureUtil l_item))
                    (progn
                    (jm_updateMultiple_1 l_gameFeatureUtil l_item))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "itemStateChanged" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GameFeatureItemStateListener" "ItemStateListener")


(JR.classPackage "GameFeatureItemStateListener" "org.allbinary.game.configuration.feature")

