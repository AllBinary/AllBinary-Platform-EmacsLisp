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

(defclass CompositeRTSFormInput (RTSFormInput)
  ((f_rtsFormInputArray :initform nil)
   (f_itemIndex :initform nil)
   (f_isPrimaryWaypointCreator :initform nil)))

    
(defun CompositeRTSFormInput.jnew_3 (l_groupInterface l_isPrimaryWaypointCreator l_itemIndex)
  (let ((this (make-instance 'CompositeRTSFormInput)))
    (CompositeRTSFormInput.jinit_3 this l_groupInterface l_isPrimaryWaypointCreator l_itemIndex)
    this))

(defun CompositeRTSFormInput.jinit_3 (this l_groupInterface l_isPrimaryWaypointCreator l_itemIndex)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this l_groupInterface)
    
    
     nil)
        (setf (JR.lexicalField this 'f_itemIndex) l_itemIndex)
        (setf (JR.lexicalField this 'f_isPrimaryWaypointCreator) l_isPrimaryWaypointCreator)
        (setf (JR.lexicalField this 'f_rtsFormInputArray) (JR.newArray nil 2))
        (setf (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) (WaypointRTSFormInput.jnew_2 (JR.lexicalField this 'f_groupInterfaceArray) l_isPrimaryWaypointCreator))
        (setf (aref (JR.lexicalField this 'f_rtsFormInputArray) 1) (UnitRTSFormInput.jnew_1 (JR.lexicalField this 'f_groupInterfaceArray)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this CompositeRTSFormInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_size l_index)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_size (length (JR.lexicalField this 'f_rtsFormInputArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_setAllBinaryGameLayerManager_1 (aref (JR.lexicalField this 'f_rtsFormInputArray) l_index) l_allBinaryGameLayerManager))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_processAtPoint_4) (cl-defgeneric jm_processAtPoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processAtPoint_4 ((this CompositeRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_point (with-no-warnings (cl-next-method-p)) (cl-find-class 'GPoint) (not (JR.instanceOf l_point 'GPoint)))) (cl-call-next-method)
  (let (l_scrollSelectionForm l_index)
    (cl-block jreturn
        (setf l_scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 l_rtsPlayerLayerInterface))
        (setf l_index (jm_getSelectedIndexForPoint_1 l_scrollSelectionForm l_point))
        (if (and (jm_isStickyItemSelected_0 this) (eq l_associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (<= (jm_getSelectedStickyItemIndex_0 this) (aref (JR.lexicalField this 'f_itemIndex) 0))
                (progn
                (jm_processAtPoint_4 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point))))
            (if (> l_index (aref (JR.lexicalField this 'f_itemIndex) 0))
            (progn
            (jm_processAtPoint_4 (aref (JR.lexicalField this 'f_rtsFormInputArray) 1) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point))))))))

    
(unless (fboundp 'jm_processGameSpecific_5) (cl-defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processGameSpecific_5 ((this CompositeRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_INDEX_LABEL) (JR.str l_index)) " > ") (JR.str (aref (JR.lexicalField this 'f_itemIndex) 0))) this (slot-value l_commonStrings 'f_PROCESS))
        (if (and (jm_isStickyItemSelected_0 this) (eq l_associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (<= (jm_getSelectedStickyItemIndex_0 this) (aref (JR.lexicalField this 'f_itemIndex) 0))
                (progn
                (jm_processGameSpecific_5 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index))))
            (if (> l_index (aref (JR.lexicalField this 'f_itemIndex) 0))
            (progn
            (jm_processGameSpecific_5 (aref (JR.lexicalField this 'f_rtsFormInputArray) 1) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index))))))))

    
(unless (fboundp 'jm_processSticky_4) (cl-defgeneric jm_processSticky_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processSticky_4 ((this CompositeRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_point (with-no-warnings (cl-next-method-p)) (cl-find-class 'GPoint) (not (JR.instanceOf l_point 'GPoint)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_processSticky_4 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point))))))

    
(unless (fboundp 'jm_processStickyGameSpecific_5) (cl-defgeneric jm_processStickyGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processStickyGameSpecific_5 ((this CompositeRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_processStickyGameSpecific_5 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)))))

    
(unless (fboundp 'jm_getSelectedStickyItemIndex_0) (cl-defgeneric jm_getSelectedStickyItemIndex_0 (this)))
(cl-defmethod jm_getSelectedStickyItemIndex_0 ((this CompositeRTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSelectedStickyItemIndex_0 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0))))))

    
(unless (fboundp 'jm_isStickyItemSelected_0) (cl-defgeneric jm_isStickyItemSelected_0 (this)))
(cl-defmethod jm_isStickyItemSelected_0 ((this CompositeRTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isStickyItemSelected_0 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0))))))

    
(unless (fboundp 'jm_setStickyItemSelected_1) (cl-defgeneric jm_setStickyItemSelected_1 (this p1)))
(cl-defmethod jm_setStickyItemSelected_1 ((this CompositeRTSFormInput) l_stickyItemSelected)
  (let ()
    (cl-block jreturn
        (jm_setStickyItemSelected_1 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) l_stickyItemSelected))))

    
(unless (fboundp 'jm_getSelectedStickyItem_0) (cl-defgeneric jm_getSelectedStickyItem_0 (this)))
(cl-defmethod jm_getSelectedStickyItem_0 ((this CompositeRTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSelectedStickyItem_0 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0))))))

    
(unless (fboundp 'jm_setSelectedStickyItem_1) (cl-defgeneric jm_setSelectedStickyItem_1 (this p1)))
(cl-defmethod jm_setSelectedStickyItem_1 ((this CompositeRTSFormInput) l_selectedStickyItem)
  (if (or (and l_selectedStickyItem (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_selectedStickyItem 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setSelectedStickyItem_1 (aref (JR.lexicalField this 'f_rtsFormInputArray) 0) l_selectedStickyItem)))))
(JR.inheritStatics "CompositeRTSFormInput" "RTSFormInput")


(JR.classPackage "CompositeRTSFormInput" "org.allbinary.game.input.form")

