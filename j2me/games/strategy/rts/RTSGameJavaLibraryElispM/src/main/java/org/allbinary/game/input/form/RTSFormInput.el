;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass RTSFormInput (JObject)
  ((f_logUtil :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_hashtable :initform nil)
   (f_newUnconstructedRTSLayerInterfaceArray :initform nil)
   (f_groupInterfaceArray :initform nil)
   (f_selectedGeographicCellPosition :initform nil)
   (f_stickyItemSelected :initform nil)
   (f_selectedStickyItemIndex :initform 0)
   (f_selectedStickyItem :initform nil)))

    
(defun RTSFormInput.jnew_1 (l_groupInterfaceArray)
  (let ((this (make-instance 'RTSFormInput)))
    (RTSFormInput.jinit_1 this l_groupInterfaceArray)
    this))

(defun RTSFormInput.jinit_1 (this l_groupInterfaceArray)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) (JR.newArray nil 7))
    
    (setf (slot-value this 'f_selectedGeographicCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (setf (slot-value this 'f_selectedStickyItem) (ABCustomItem.jm_getNullInstance_0))
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_index) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_groupInterfaceArray) l_groupInterfaceArray)
        (jm_put_2 (JR.lexicalField this 'f_hashtable) (slot-value (DirectionFactory.jm_getInstance_0) 'f_NAME) (slot-value (DirectionFactory.jm_getInstance_0) 'f_DOWN))
        (if (not (null l_groupInterfaceArray))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_hashtable) (slot-value (JR.lexicalField this 'f_groupCommonFactory) 'f_ID) l_groupInterfaceArray)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this RTSFormInput) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processAtPoint_4) (cl-defgeneric jm_processAtPoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processAtPoint_4 ((this RTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point)
  (let (l_index l_scrollSelectionForm l_item)
    (cl-block jreturn
        (setf l_index (jm_getIndexAt_2 this l_rtsPlayerLayerInterface l_point))
        (if (< l_index 0)
            (progn
            (cl-return-from jreturn)))
        (setf l_scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 l_rtsPlayerLayerInterface))
        (setf l_item (jm_get_1 l_scrollSelectionForm l_index))
        (if (null l_item)
            (progn
            (cl-return-from jreturn)))
        (jm_processGameSpecific_5 this l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this RTSFormInput) l_layerManager)
  (let ()
    (cl-block jreturn
        (jm_setAllBinaryGameLayerManager_1 this l_layerManager))))

    
(unless (fboundp 'jm_processGameSpecific_5) (cl-defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processGameSpecific_5 ((this RTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processSticky_4) (cl-defgeneric jm_processSticky_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processSticky_4 ((this RTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point)
  (let (l_index l_scrollSelectionForm l_item)
    (cl-block jreturn
        (setf l_index (jm_getIndexAt_2 this l_rtsPlayerLayerInterface l_point))
        (if (< l_index 0)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 l_rtsPlayerLayerInterface))
        (setf l_item (jm_get_1 l_scrollSelectionForm l_index))
        (if (null l_item)
            (progn
            (cl-return-from jreturn nil)))
        (jm_processStickyGameSpecific_5 this l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_processStickyGameSpecific_5) (cl-defgeneric jm_processStickyGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processStickyGameSpecific_5 ((this RTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getItemAt_2) (cl-defgeneric jm_getItemAt_2 (this p1 p2)))
(cl-defmethod jm_getItemAt_2 ((this RTSFormInput) l_rtsPlayerLayerInterface l_point)
  (let (l_scrollSelectionForm)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Point: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_point))) this "getItemAt")
        (setf l_scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 l_rtsPlayerLayerInterface))
        (cl-return-from jreturn (jm_getSelectedItem_1 l_scrollSelectionForm l_point)))))

    
(unless (fboundp 'jm_getIndexAt_2) (cl-defgeneric jm_getIndexAt_2 (this p1 p2)))
(cl-defmethod jm_getIndexAt_2 ((this RTSFormInput) l_rtsPlayerLayerInterface l_point)
  (let (l_scrollSelectionForm)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Point: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_point))) this "getItemAt")
        (setf l_scrollSelectionForm (jm_getCurrentScrollSelectionForm_0 l_rtsPlayerLayerInterface))
        (cl-return-from jreturn (jm_getSelectedIndexForPoint_1 l_scrollSelectionForm l_point)))))

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this RTSFormInput) l_layerManager l_aItem l_geographicMapCellPosition)
  (let (l_item l_layerInterfaceFactoryInterface l_cellPoint)
    (cl-block jreturn
        (setf l_item l_aItem)
        (setf l_layerInterfaceFactoryInterface (jm_getLayerInterfaceFactoryInterface_0 l_item))
        (setf l_cellPoint (jm_getPoint_0 l_geographicMapCellPosition))
        (if (not (null l_layerInterfaceFactoryInterface))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_hashtable) (AllBinaryGameLayerManager.jstatic_ID) l_layerManager)
            (cl-return-from jreturn (jm_getNextInstance_4 l_layerInterfaceFactoryInterface (jm_getHashtable_0 this) (jm_getX_0 l_cellPoint) (jm_getY_0 l_cellPoint) (jm_getZ_0 l_cellPoint)))))
        (cl-return-from jreturn (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))

    
(unless (fboundp 'jm_getSelectedGeographicCellPosition_0) (cl-defgeneric jm_getSelectedGeographicCellPosition_0 (this)))
(cl-defmethod jm_getSelectedGeographicCellPosition_0 ((this RTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedGeographicCellPosition)))))

    
(unless (fboundp 'jm_setSelectedGeographicCellPosition_1) (cl-defgeneric jm_setSelectedGeographicCellPosition_1 (this p1)))
(cl-defmethod jm_setSelectedGeographicCellPosition_1 ((this RTSFormInput) l_selectedGeographicCellPosition)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Selected GeographicMapCellPosition: ") (jm_toString_0 l_selectedGeographicCellPosition))) this "setSelectedGeographicCellPosition")
        (setf (JR.lexicalField this 'f_selectedGeographicCellPosition) l_selectedGeographicCellPosition))))

    
(unless (fboundp 'jm_isStickyItemSelected_0) (cl-defgeneric jm_isStickyItemSelected_0 (this)))
(cl-defmethod jm_isStickyItemSelected_0 ((this RTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_stickyItemSelected)))))

    
(unless (fboundp 'jm_setStickyItemSelected_1) (cl-defgeneric jm_setStickyItemSelected_1 (this p1)))
(cl-defmethod jm_setStickyItemSelected_1 ((this RTSFormInput) l_stickyItemSelected)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_stickyItemSelected) l_stickyItemSelected))))

    
(unless (fboundp 'jm_getSelectedStickyItem_0) (cl-defgeneric jm_getSelectedStickyItem_0 (this)))
(cl-defmethod jm_getSelectedStickyItem_0 ((this RTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedStickyItem)))))

    
(unless (fboundp 'jm_setSelectedStickyItem_1) (cl-defgeneric jm_setSelectedStickyItem_1 (this p1)))
(cl-defmethod jm_setSelectedStickyItem_1 ((this RTSFormInput) l_selectedStickyItem)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedStickyItem) l_selectedStickyItem))))

    
(unless (fboundp 'jm_getSelectedStickyItemIndex_0) (cl-defgeneric jm_getSelectedStickyItemIndex_0 (this)))
(cl-defmethod jm_getSelectedStickyItemIndex_0 ((this RTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedStickyItemIndex)))))

    
(unless (fboundp 'jm_setSelectedStickyItemIndex_1) (cl-defgeneric jm_setSelectedStickyItemIndex_1 (this p1)))
(cl-defmethod jm_setSelectedStickyItemIndex_1 ((this RTSFormInput) l_selectedStickyItemIndex)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedStickyItemIndex) l_selectedStickyItemIndex))))

    
(unless (fboundp 'jm_getHashtable_0) (cl-defgeneric jm_getHashtable_0 (this)))
(cl-defmethod jm_getHashtable_0 ((this RTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))


(JR.classPackage "RTSFormInput" "org.allbinary.game.input.form")

