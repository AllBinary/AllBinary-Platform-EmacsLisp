;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.input.form

(defclass TechRTSFormInput (RTSFormInput)
  ((f_EVENT :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)))

    
(defun TechRTSFormInput.jnew_1 (l_groupInterface)
  (let ((this (make-instance 'TechRTSFormInput)))
    (TechRTSFormInput.jinit_1 this l_groupInterface)
    this))

(defun TechRTSFormInput.jinit_1 (this l_groupInterface)
  (let (l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this l_groupInterface)
    (setf (slot-value this 'f_EVENT) (AllBinaryEventObject.jnew_1 this))
     nil)
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this TechRTSFormInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))))))

    
(unless (fboundp 'jm_processGameSpecific_5) (cl-defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processGameSpecific_5 ((this TechRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_itemIndex)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let (l_commonStrings l_stringMaker l_technologyRTSInterfaceImageItem l_rtsInterface l_cost l_capital)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_process_1) this l_layerManager)
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_technologyRTSInterfaceImageItem l_item)
        (setf l_rtsInterface (jm_getRtsInterface_0 l_technologyRTSInterfaceImageItem))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 l_stringMaker "isUpgradeable: ") (jm_isUpgradeable_0 l_rtsInterface))) this (slot-value l_commonStrings 'f_PROCESS))
        (if (jm_isUpgradeable_0 l_rtsInterface)
            (progn
            (setf l_cost (jm_getUpgradeCost_0 l_rtsInterface))
            (setf l_capital (jm_getCapital_0 l_rtsPlayerLayerInterface))
            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 l_stringMaker l_cost) "<=") (jm_getTotalMoney_0 l_capital))) this (slot-value l_commonStrings 'f_PROCESS))
            (if (<= l_cost (jm_getTotalMoney_0 l_capital))
                (progn
                (jm_add_1 l_rtsPlayerLayerInterface (BuildingSound.jm_getInstance_0))
                (jm_removeMoney_1 l_capital l_cost)
                (jm_upgrade_0 l_rtsInterface)
                (jm_update_0 l_technologyRTSInterfaceImageItem)
                (jm_fireEvent_1 (TechEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_EVENT)))
                (progn
                (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_noMoneyGameNotificationEvent))))))))))))
(JR.inheritStatics "TechRTSFormInput" "RTSFormInput")


(JR.classPackage "TechRTSFormInput" "org.allbinary.game.input.form")

