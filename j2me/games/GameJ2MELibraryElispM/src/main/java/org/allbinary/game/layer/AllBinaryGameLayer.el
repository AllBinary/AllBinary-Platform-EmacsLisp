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

(defclass AllBinaryGameLayer (AllBinaryLayer)
  ((f_commonStrings :initform nil)
   (f_basicSetColorUtil :initform nil)
   (f_RED :initform nil)
   (f_paintable :initform nil)
   (f_gameKeyEventList :initform nil)))

(JR.registerInterfaces (quote AllBinaryGameLayer) (quote (ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface )))

    
(defun AllBinaryGameLayer.jm_createPaintable_0 ()
  (let ()
    (cl-block jreturn
        (if (SWTUtil.jstatic_isSWT)
            (progn
            (cl-return-from jreturn (SWTBlackPaintable.jnew_0))))
        (cl-return-from jreturn (NullPaintable.jm_getInstance_0)))))

    
(defun AllBinaryGameLayer.jnew_3 (l_name l_layerInfo l_viewPosition)
  (let ((this (make-instance 'AllBinaryGameLayer)))
    (AllBinaryGameLayer.jinit_3 this l_name l_layerInfo l_viewPosition)
    this))

(defun AllBinaryGameLayer.jinit_3 (this l_name l_layerInfo l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this l_name l_layerInfo l_viewPosition)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_RED) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))
    (setf (slot-value this 'f_paintable) (AllBinaryGameLayer.jm_createPaintable_0))
    (setf (slot-value this 'f_gameKeyEventList) (BasicArrayListD.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this AllBinaryGameLayer) l_gl)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_move_0) (cl-defgeneric jm_move_0 (this)))
(cl-defmethod jm_move_0 ((this AllBinaryGameLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getGameKeyEventList_0) (cl-defgeneric jm_getGameKeyEventList_0 (this)))
(cl-defmethod jm_getGameKeyEventList_0 ((this AllBinaryGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameKeyEventList)))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this AllBinaryGameLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this AllBinaryGameLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this AllBinaryGameLayer) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onViewPositionChangeEvent_0) (cl-defgeneric jm_onViewPositionChangeEvent_0 (this)))
(cl-defmethod jm_onViewPositionChangeEvent_0 ((this AllBinaryGameLayer))
  (let ()
    (cl-block jreturn
        (jm_onChangeEvent_1 this (JR.lexicalField this 'f_viewPositionEvent)))))

    
(unless (fboundp 'jm_onChangeEvent_1) (cl-defgeneric jm_onChangeEvent_1 (this p1)))
(cl-defmethod jm_onChangeEvent_1 ((this AllBinaryGameLayer) l_layerManagerEvent)
  (if (or (and l_layerManagerEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'ViewPositionEvent) (not (JR.instanceOf l_layerManagerEvent 'ViewPositionEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (GameLayerUtil.jm_isOnScreen_1 this)
            (progn
            (jm_setVisible_1 this t))
            (progn
            (jm_setVisible_1 this nil)))))))

    
(unless (fboundp 'jm_paintFirst_1) (cl-defgeneric jm_paintFirst_1 (this p1)))
(cl-defmethod jm_paintFirst_1 ((this AllBinaryGameLayer) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_paintable) l_graphics))))

    
(unless (fboundp 'jm_paintDebug_1) (cl-defgeneric jm_paintDebug_1 (this p1)))
(cl-defmethod jm_paintDebug_1 ((this AllBinaryGameLayer) l_graphics)
  (let (l_viewPosition l_viewX l_viewY)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (setf l_viewX (jm_getX_0 l_viewPosition))
        (setf l_viewY (jm_getY_0 l_viewPosition))
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_RED))
        (jm_drawRect_4 l_graphics l_viewX l_viewY (jm_getWidth_0 this) (jm_getHeight_0 this)))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this AllBinaryGameLayer) l_width)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AllBinaryLayer) (function jm_setLayerWidth_1) this l_width)
        (jm_setHalfWidth_1 this (ash l_width (- (logand 1 31)))))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this AllBinaryGameLayer) l_height)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AllBinaryLayer) (function jm_setLayerHeight_1) this l_height)
        (jm_setHalfHeight_1 this (ash l_height (- (logand 1 31)))))))
(JR.inheritStatics "AllBinaryGameLayer" "AllBinaryLayer")
(JR.inheritStatics "AllBinaryGameLayer" "ViewPositionEventListenerInterface")
(JR.inheritStatics "AllBinaryGameLayer" "OpenGLSurfaceChangedInterface")


(JR.classPackage "AllBinaryGameLayer" "org.allbinary.game.layer")

