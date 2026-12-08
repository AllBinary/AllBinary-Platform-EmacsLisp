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
;;;; package org.allbinary.game.input

(defclass ScrollMapPlayerGameInput (PlayerGameInput)
  ((f_inputProcessorArray :initform nil)
   (f_border :initform 0)
   (f_inputList :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_maxBottom :initform 0)
   (f_maxRight :initform 0)
   (f_scrollMapEvent :initform nil)))

    
(defun ScrollMapPlayerGameInput.jnew_3 (l_geographicMapInterface l_list l_playerInputId)
  (let ((this (make-instance 'ScrollMapPlayerGameInput)))
    (ScrollMapPlayerGameInput.jinit_3 this l_geographicMapInterface l_list l_playerInputId)
    this))

(defun ScrollMapPlayerGameInput.jinit_3 (this l_geographicMapInterface l_list l_playerInputId)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this l_list (BasicArrayListD.jnew_0) l_playerInputId)
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_border) 150)
    
    (setf (slot-value this 'f_isSingleKeyProcessing) (or (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_PRESS))))
    
    
    
    (setf (slot-value this 'f_scrollMapEvent) (ScrollMapEvent.jnew_1 this)) nil)
        (jm_initInputProcessors_0 this)
        (setf (JR.lexicalField this 'f_geographicMapInterface) l_geographicMapInterface)
        (setf (JR.lexicalField this 'f_inputList) l_list)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_move_2) (cl-defgeneric jm_move_2 (this p1 p2)))
(cl-defmethod jm_move_2 ((this ScrollMapPlayerGameInput) l_dx l_dy)
  (let (l_terrainTiledLayer)
    (cl-block jreturn
        (setf l_terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (jm_moveDXY_2 l_terrainTiledLayer (JR.i32 (- l_dx)) (JR.i32 (- l_dy)))
        (jm_setDxDy_2 (JR.lexicalField this 'f_scrollMapEvent) (JR.i32 (- l_dx)) (JR.i32 (- l_dy)))
        (jm_fireEvent_1 (ScrollMapEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_scrollMapEvent)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ScrollMapPlayerGameInput))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxBottom) (jm_getSpecialHeight_0 this))
        (setf (JR.lexicalField this 'f_maxRight) (jm_getSpecialWidth_0 this)))))

    
(unless (fboundp 'jm_scrollMiddleX_0) (cl-defgeneric jm_scrollMiddleX_0 (this)))
(cl-defmethod jm_scrollMiddleX_0 ((this ScrollMapPlayerGameInput))
  (let (l_terrainTiledLayer l_displayInfo l_diffX)
    (cl-block jreturn
        (setf l_terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (jm_move_2 this (JR.i32 (- (jm_getXP_0 l_terrainTiledLayer))) 0)
        (if (< (jm_getWidth_0 l_terrainTiledLayer) (jm_getLastWidth_0 l_displayInfo))
            (progn
            (setf l_diffX (ash (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) (jm_getWidth_0 l_terrainTiledLayer))) (- (logand 1 31))))
            (jm_move_2 this (JR.i32 (- l_diffX)) 0))
            (progn
            (setf l_diffX (ash (JR.i32 (- (jm_getWidth_0 l_terrainTiledLayer) (jm_getLastWidth_0 l_displayInfo))) (- (logand 1 31))))
            (jm_move_2 this l_diffX 0))))))

    
(unless (fboundp 'jm_scrollY_1) (cl-defgeneric jm_scrollY_1 (this p1)))
(cl-defmethod jm_scrollY_1 ((this ScrollMapPlayerGameInput) l_anchor)
  (let (l_terrainTiledLayer l_displayInfo l_diffY)
    (cl-block jreturn
        (setf l_terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (= l_anchor (Graphics.jstatic_TOP))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Top" this "scrollY"))
            (if (= l_anchor (Graphics.jstatic_BOTTOM))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Bottom" this "scrollY")
            (setf l_diffY (JR.i32 (- (jm_getHeight_0 l_terrainTiledLayer) (jm_getLastHeight_0 l_displayInfo))))
            (jm_move_2 this 0 l_diffY))
            (if (= l_anchor (Graphics.jstatic_VCENTER))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Center" this "scrollY")
            (setf l_diffY (JR.idiv (JR.i32 (- (jm_getHeight_0 l_terrainTiledLayer) (jm_getLastHeight_0 l_displayInfo))) 2))
            (jm_move_2 this 0 l_diffY))
            (progn
            (JR.throw (JR.newException "Exception" "No Such Anchor Supported")))))))))

    
(unless (fboundp 'jm_up_0) (cl-defgeneric jm_up_0 (this)))
(cl-defmethod jm_up_0 ((this ScrollMapPlayerGameInput))
  (let (l_y)
    (cl-block jreturn
        (setf l_y (JR.i32 (- (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))) 10)))
        (if (jm_keepOnMapMinY_1 this l_y)
            (progn
            (jm_move_2 this 0 (JR.i32 (- 10))))))))

    
(unless (fboundp 'jm_down_0) (cl-defgeneric jm_down_0 (this)))
(cl-defmethod jm_down_0 ((this ScrollMapPlayerGameInput))
  (let (l_y)
    (cl-block jreturn
        (setf l_y (JR.i32 (+ (JR.i32 (- (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))))) 10)))
        (if (jm_keepOnMapMaxY_1 this l_y)
            (progn
            (jm_move_2 this 0 10))))))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this ScrollMapPlayerGameInput))
  (let (l_x)
    (cl-block jreturn
        (setf l_x (JR.i32 (+ (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))) 10)))
        (if (jm_keepOnMapMinX_1 this l_x)
            (progn
            (jm_move_2 this 10 0))))))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this ScrollMapPlayerGameInput))
  (let (l_x)
    (cl-block jreturn
        (setf l_x (JR.i32 (- (JR.i32 (- (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))))) 10)))
        (if (jm_keepOnMapMaxX_1 this l_x)
            (progn
            (jm_move_2 this (JR.i32 (- 10)) 0))))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this ScrollMapPlayerGameInput))
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_UP)) (ScrollMapUpGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_DOWN)) (ScrollMapDownGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM9)) (ScrollMapRightGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM7)) (ScrollMapLeftGameInputProcessor.jnew_1 this))
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processInputKey_1) (cl-defgeneric jm_processInputKey_1 (this p1)))
(cl-defmethod jm_processInputKey_1 ((this ScrollMapPlayerGameInput) l_key)
  (let ()
    (cl-block jreturn
        (jm_processEvent_2 (aref (JR.lexicalField this 'f_inputProcessorArray) l_key) (AllBinaryGameLayerManager.jm_getNullInstance_0) (GameKeyEvent.jstatic_NONE)))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this ScrollMapPlayerGameInput) l_layerManager)
  (let (l_size l_key l_gameKeyEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_inputList)))
            (setf l_key 0)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_gameKeyEvent (jm_get_1 (JR.lexicalField this 'f_inputList) l_index))
                (setf l_key (jm_getKey_0 l_gameKeyEvent))
                (jm_processInputKey_1 this l_key))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (JR.lexicalField this 'f_isSingleKeyProcessing)
                (progn
                (jm_clear_0 this))
                (progn
                (jm_update_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_INPUT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getSpecialHeight_0) (cl-defgeneric jm_getSpecialHeight_0 (this)))
(cl-defmethod jm_getSpecialHeight_0 ((this ScrollMapPlayerGameInput))
  (let (l_terrainTiledLayer l_displayInfo)
    (cl-block jreturn
        (setf l_terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (jm_getHeight_0 l_terrainTiledLayer) (jm_getLastHeight_0 l_displayInfo))
            (progn
            (cl-return-from jreturn (JR.i32 (- (jm_getHeight_0 l_terrainTiledLayer) (jm_getLastHeight_0 l_displayInfo)))))
            (progn
            (cl-return-from jreturn (JR.i32 (+ (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) (jm_getHeight_0 l_terrainTiledLayer))) (jm_getCellHeight_0 l_terrainTiledLayer)))))))))

    
(unless (fboundp 'jm_getSpecialWidth_0) (cl-defgeneric jm_getSpecialWidth_0 (this)))
(cl-defmethod jm_getSpecialWidth_0 ((this ScrollMapPlayerGameInput))
  (let (l_terrainTiledLayer l_displayInfo)
    (cl-block jreturn
        (setf l_terrainTiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (jm_getWidth_0 l_terrainTiledLayer) (jm_getLastWidth_0 l_displayInfo))
            (progn
            (cl-return-from jreturn (JR.i32 (- (jm_getWidth_0 l_terrainTiledLayer) (jm_getLastWidth_0 l_displayInfo)))))
            (progn
            (cl-return-from jreturn (JR.i32 (+ (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) (jm_getWidth_0 l_terrainTiledLayer))) (jm_getCellWidth_0 l_terrainTiledLayer)))))))))

    
(unless (fboundp 'jm_keepOnMapMaxY_1) (cl-defgeneric jm_keepOnMapMaxY_1 (this p1)))
(cl-defmethod jm_keepOnMapMaxY_1 ((this ScrollMapPlayerGameInput) l_newY)
  (let (l_y)
    (cl-block jreturn
        (setf l_y (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))))
        (if (> l_y (JR.i32 (+ (JR.lexicalField this 'f_maxBottom) (JR.lexicalField this 'f_border))))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_keepOnMapMinY_1) (cl-defgeneric jm_keepOnMapMinY_1 (this p1)))
(cl-defmethod jm_keepOnMapMinY_1 ((this ScrollMapPlayerGameInput) l_newY)
  (let (l_y)
    (cl-block jreturn
        (setf l_y (jm_getYP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))))
        (if (< l_y (JR.i32 (- (JR.lexicalField this 'f_border))))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_keepOnMapMaxX_1) (cl-defgeneric jm_keepOnMapMaxX_1 (this p1)))
(cl-defmethod jm_keepOnMapMaxX_1 ((this ScrollMapPlayerGameInput) l_newX)
  (let (l_x)
    (cl-block jreturn
        (setf l_x (jm_getXP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))))
        (if (< l_x (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_maxRight))) (JR.lexicalField this 'f_border))))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_keepOnMapMinX_1) (cl-defgeneric jm_keepOnMapMinX_1 (this p1)))
(cl-defmethod jm_keepOnMapMinX_1 ((this ScrollMapPlayerGameInput) l_newX)
  (let (l_x)
    (cl-block jreturn
        (setf l_x (jm_getXP_0 (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface))))
        (if (> l_x (JR.lexicalField this 'f_border))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))
(JR.inheritStatics "ScrollMapPlayerGameInput" "PlayerGameInput")


(JR.classPackage "ScrollMapPlayerGameInput" "org.allbinary.game.input")

