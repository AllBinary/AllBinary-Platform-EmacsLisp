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
;;;; package org.allbinary.game.layer

(defclass AllBinaryGameLayerManager (AllBinaryLayerManager)
  ((f_backgroundBasicColor :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_gameInfo :initform nil)
   (f_playerGameInputCompositeInterface :initform nil)))

(defvar AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER :jnone)
(defun AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER ()
  (when (eq AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER :jnone) (setq AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER nil) (setq AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER)
(defun AllBinaryGameLayerManager.jset_NULL_ALLBINARY_LAYER_MANAGER (value) (setq AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER value))
(gv-define-simple-setter AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER AllBinaryGameLayerManager.jset_NULL_ALLBINARY_LAYER_MANAGER)

(defvar AllBinaryGameLayerManager.jcell_ID :jnone)
(defun AllBinaryGameLayerManager.jstatic_ID ()
  (when (eq AllBinaryGameLayerManager.jcell_ID :jnone) (setq AllBinaryGameLayerManager.jcell_ID nil) (setq AllBinaryGameLayerManager.jcell_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 22)))
  AllBinaryGameLayerManager.jcell_ID)
(defun AllBinaryGameLayerManager.jset_ID (value) (setq AllBinaryGameLayerManager.jcell_ID value))
(gv-define-simple-setter AllBinaryGameLayerManager.jstatic_ID AllBinaryGameLayerManager.jset_ID)

    
(defun AllBinaryGameLayerManager.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER) (AllBinaryGameLayerManager.jnew_3 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE) (GameInfo.jstatic_NONE)))))
        (cl-return-from jreturn (AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER)))))

    
(defun AllBinaryGameLayerManager.jnew_3 (l_backgroundBasicColor l_foregroundBasicColor l_gameInfo)
  (let ((this (make-instance 'AllBinaryGameLayerManager)))
    (AllBinaryGameLayerManager.jinit_3 this l_backgroundBasicColor l_foregroundBasicColor l_gameInfo)
    this))

(defun AllBinaryGameLayerManager.jinit_3 (this l_backgroundBasicColor l_foregroundBasicColor l_gameInfo)
  (JR.superInit "AllBinaryLayerManager" 0 this)
    
    
    
    (setf (slot-value this 'f_playerGameInputCompositeInterface) (NullPlayerGameInputComposite.jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE))
  (let (l_itemColorFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor)
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor)
        (setf l_itemColorFactory (ItemColorFactory.jm_getInstance_0))
        (setf (slot-value l_itemColorFactory 'f_INVERT_PAINT) (jm_intValue_0 (JR.lexicalField this 'f_backgroundBasicColor)))
        (setf (slot-value l_itemColorFactory 'f_PAINT) (jm_intValue_0 (JR.lexicalField this 'f_foregroundBasicColor)))
        (setf (JR.lexicalField this 'f_gameInfo) l_gameInfo)))
  this)

    
(unless (fboundp 'jm_getLayerManager_0) (cl-defgeneric jm_getLayerManager_0 (this)))
(cl-defmethod jm_getLayerManager_0 ((this AllBinaryGameLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AllBinaryGameLayerManager))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this AllBinaryGameLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_backgroundBasicColor)))))

    
(unless (fboundp 'jm_setBackgroundBasicColor_1) (cl-defgeneric jm_setBackgroundBasicColor_1 (this p1)))
(cl-defmethod jm_setBackgroundBasicColor_1 ((this AllBinaryGameLayerManager) l_backgroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor)
        (setf (slot-value (ItemColorFactory.jm_getInstance_0) 'f_INVERT_PAINT) (jm_intValue_0 (JR.lexicalField this 'f_backgroundBasicColor))))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this AllBinaryGameLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_foregroundBasicColor)))))

    
(unless (fboundp 'jm_setForegroundBasicColor_1) (cl-defgeneric jm_setForegroundBasicColor_1 (this p1)))
(cl-defmethod jm_setForegroundBasicColor_1 ((this AllBinaryGameLayerManager) l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor)
        (setf (slot-value (ItemColorFactory.jm_getInstance_0) 'f_PAINT) (jm_intValue_0 (JR.lexicalField this 'f_foregroundBasicColor))))))

    
(unless (fboundp 'jm_getGameInfo_0) (cl-defgeneric jm_getGameInfo_0 (this)))
(cl-defmethod jm_getGameInfo_0 ((this AllBinaryGameLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInfo)))))

    
(unless (fboundp 'jm_setGameInfo_1) (cl-defgeneric jm_setGameInfo_1 (this p1)))
(cl-defmethod jm_setGameInfo_1 ((this AllBinaryGameLayerManager) l_gameInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameInfo) l_gameInfo))))

    
(unless (fboundp 'jm_setLayerProcessorList_1) (cl-defgeneric jm_setLayerProcessorList_1 (this p1)))
(cl-defmethod jm_setLayerProcessorList_1 ((this AllBinaryGameLayerManager) l_list)
  (let (l_layerProcessorInterfaceArray l_size l_index)
    (cl-block jreturn
        (setf l_layerProcessorInterfaceArray (JR.newArray nil (jm_size_0 l_list)))
        (setf l_size (length l_layerProcessorInterfaceArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_layerProcessorInterfaceArray l_index) (aref (slot-value l_list 'f_objectArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setLayerProcessorArray_1 this l_layerProcessorInterfaceArray))))

    
(unless (fboundp 'jm_setPlayerGameInputCompositeInterface_1) (cl-defgeneric jm_setPlayerGameInputCompositeInterface_1 (this p1)))
(cl-defmethod jm_setPlayerGameInputCompositeInterface_1 ((this AllBinaryGameLayerManager) l_playerGameInputCompositeInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_playerGameInputCompositeInterface) l_playerGameInputCompositeInterface))))

    
(unless (fboundp 'jm_getPlayerGameInputCompositeInterface_0) (cl-defgeneric jm_getPlayerGameInputCompositeInterface_0 (this)))
(cl-defmethod jm_getPlayerGameInputCompositeInterface_0 ((this AllBinaryGameLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playerGameInputCompositeInterface)))))
(JR.inheritStatics "AllBinaryGameLayerManager" "AllBinaryLayerManager")


(JR.classPackage "AllBinaryGameLayerManager" "org.allbinary.game.layer")

