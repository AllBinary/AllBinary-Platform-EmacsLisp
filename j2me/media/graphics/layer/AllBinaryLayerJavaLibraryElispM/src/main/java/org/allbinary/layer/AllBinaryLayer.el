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
;;;; package org.allbinary.layer

(defclass AllBinaryLayer (Layer)
  ((f_viewPositionEvent :initform nil)
   (f_halfWidth :initform 0)
   (f_halfHeight :initform 0)
   (f_name :initform nil)
   (f_viewPosition :initform nil)))

(JR.registerInterfaces (quote AllBinaryLayer) (quote (LayerInterface )))

(defvar AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER :jnone)
(defun AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER ()
  (when (eq AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER :jnone) (setq AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER nil) (setq AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER (AllBinaryLayer.jnew_3 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (RectangleFactory.jstatic_SINGLETON) (ViewPositionBase.jstatic_NULL_VIEW_POSITION))))
  AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER)
(defun AllBinaryLayer.jset_NULL_ALLBINARY_LAYER (value) (setq AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER value))
(gv-define-simple-setter AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER AllBinaryLayer.jset_NULL_ALLBINARY_LAYER)

(defvar AllBinaryLayer.jcell_TYPE :jnone)
(defun AllBinaryLayer.jstatic_TYPE ()
  (when (eq AllBinaryLayer.jcell_TYPE :jnone) (setq AllBinaryLayer.jcell_TYPE nil) (setq AllBinaryLayer.jcell_TYPE "Type: "))
  AllBinaryLayer.jcell_TYPE)
(defun AllBinaryLayer.jset_TYPE (value) (setq AllBinaryLayer.jcell_TYPE value))
(gv-define-simple-setter AllBinaryLayer.jstatic_TYPE AllBinaryLayer.jset_TYPE)

    
(defun AllBinaryLayer.jnew_3 (l_name l_rectangle l_viewPosition)
  (let ((this (make-instance 'AllBinaryLayer)))
    (AllBinaryLayer.jinit_3 this l_name l_rectangle l_viewPosition)
    this))

(defun AllBinaryLayer.jinit_3 (this l_name l_rectangle l_viewPosition)
  (let (l_localName l_point)
    (cl-block jreturn
        (progn (JR.superInit "Layer" 2 this (jm_getWidth_0 l_rectangle) (jm_getHeight_0 l_rectangle))
    (setf (slot-value this 'f_viewPositionEvent) (ViewPositionEvent.jnew_1 this))
    
    
    
    (setf (slot-value this 'f_viewPosition) (ViewPositionBase.jstatic_NULL_VIEW_POSITION)) nil)
        (setf l_localName nil)
        (setf l_localName (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_name) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (Integer.jm_toHexString_1 (jm_hashCode_1 (TsUtil.jm_getInstance_0) this)))))
        (setf (JR.lexicalField this 'f_name) l_localName)
        (setf l_point (jm_getPoint_0 l_rectangle))
        (jm_setPosition_3 this (jm_getX_0 l_point) (jm_getY_0 l_point) (jm_getZ_0 l_point))
        (jm_setHalfWidth_1 this (ash (jm_getWidth_0 this) (- (logand 1 31))))
        (jm_setHalfHeight_1 this (ash (jm_getHeight_0 this) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_viewPosition) l_viewPosition)
        (jm_setAllbinaryLayer_1 (JR.lexicalField this 'f_viewPosition) this)))
  this)

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this AllBinaryLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Layer) (function jm_setPosition_3) this l_x l_y l_z))))

    
(unless (fboundp 'jm_moveDXYZ_3) (cl-defgeneric jm_moveDXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_moveDXYZ_3 ((this AllBinaryLayer) l_dx l_dy l_dz)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Layer) (function jm_moveDXYZ_3) this l_dx l_dy l_dz))))

    
(unless (fboundp 'jm_getXP_0) (cl-defgeneric jm_getXP_0 (this)))
(cl-defmethod jm_getXP_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Layer) (function jm_getXP_0) this)))))

    
(unless (fboundp 'jm_getYP_0) (cl-defgeneric jm_getYP_0 (this)))
(cl-defmethod jm_getYP_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Layer) (function jm_getYP_0) this)))))

    
(unless (fboundp 'jm_getZP_0) (cl-defgeneric jm_getZP_0 (this)))
(cl-defmethod jm_getZP_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Layer) (function jm_getZP_0) this)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Layer) (function jm_getWidth_0) this)))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Layer) (function jm_getHeight_0) this)))))

    
(unless (fboundp 'jm_setVisible_1) (cl-defgeneric jm_setVisible_1 (this p1)))
(cl-defmethod jm_setVisible_1 ((this AllBinaryLayer) l_visible)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Layer) (function jm_setVisible_1) this l_visible))))

    
(unless (fboundp 'jm_isVisible_0) (cl-defgeneric jm_isVisible_0 (this)))
(cl-defmethod jm_isVisible_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Layer) (function jm_isVisible_0) this)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AllBinaryLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Layer) (function jm_paint_1) this l_graphics)))))

    
(unless (fboundp 'jm_onChangeEvent_1) (cl-defgeneric jm_onChangeEvent_1 (this p1)))
(cl-defmethod jm_onChangeEvent_1 ((this AllBinaryLayer) l_layerManagerEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this AllBinaryLayer) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getX2_0) (cl-defgeneric jm_getX2_0 (this)))
(cl-defmethod jm_getX2_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getXP_0 this) (jm_getWidth_0 this)))))))

    
(unless (fboundp 'jm_getY2_0) (cl-defgeneric jm_getY2_0 (this)))
(cl-defmethod jm_getY2_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getYP_0 this) (jm_getHeight_0 this)))))))

    
(unless (fboundp 'jm_getZ2_0) (cl-defgeneric jm_getZ2_0 (this)))
(cl-defmethod jm_getZ2_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (JR.i64 (+ (JR.i64 (jm_getZP_0 this)) (jm_getDepth_0 this))))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setHalfWidth_1) (cl-defgeneric jm_setHalfWidth_1 (this p1)))
(cl-defmethod jm_setHalfWidth_1 ((this AllBinaryLayer) l_halfWidth)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_halfWidth) l_halfWidth))))

    
(unless (fboundp 'jm_getHalfWidth_0) (cl-defgeneric jm_getHalfWidth_0 (this)))
(cl-defmethod jm_getHalfWidth_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_halfWidth)))))

    
(unless (fboundp 'jm_setHalfHeight_1) (cl-defgeneric jm_setHalfHeight_1 (this p1)))
(cl-defmethod jm_setHalfHeight_1 ((this AllBinaryLayer) l_halfHeight)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_halfHeight) l_halfHeight))))

    
(unless (fboundp 'jm_getHalfHeight_0) (cl-defgeneric jm_getHalfHeight_0 (this)))
(cl-defmethod jm_getHalfHeight_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_halfHeight)))))

    
(unless (fboundp 'jm_getHalfDepth_0) (cl-defgeneric jm_getHalfDepth_0 (this)))
(cl-defmethod jm_getHalfDepth_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.idiv (JR.i32 (jm_getDepth_0 this)) 2)))))

    
(unless (fboundp 'jm_getViewPosition_0) (cl-defgeneric jm_getViewPosition_0 (this)))
(cl-defmethod jm_getViewPosition_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_viewPosition)))))

    
(unless (fboundp 'jm_setViewPosition_1) (cl-defgeneric jm_setViewPosition_1 (this p1)))
(cl-defmethod jm_setViewPosition_1 ((this AllBinaryLayer) l_viewPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_viewPosition) l_viewPosition))))

    
(unless (fboundp 'jm_getGroupInterface_0) (cl-defgeneric jm_getGroupInterface_0 (this)))
(cl-defmethod jm_getGroupInterface_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY)))))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (cl-defgeneric jm_implmentsTickableInterface_0 (this)))
(cl-defmethod jm_implmentsTickableInterface_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_implmentsGameInputInterface_0) (cl-defgeneric jm_implmentsGameInputInterface_0 (this)))
(cl-defmethod jm_implmentsGameInputInterface_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_implmentsArtificialIntelligenceCompositeInterface_0) (cl-defgeneric jm_implmentsArtificialIntelligenceCompositeInterface_0 (this)))
(cl-defmethod jm_implmentsArtificialIntelligenceCompositeInterface_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_implmentsCollidableInterface_0) (cl-defgeneric jm_implmentsCollidableInterface_0 (this)))
(cl-defmethod jm_implmentsCollidableInterface_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_implementsThreedInterface_0) (cl-defgeneric jm_implementsThreedInterface_0 (this)))
(cl-defmethod jm_implementsThreedInterface_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getMultiPlayerType_0) (cl-defgeneric jm_getMultiPlayerType_0 (this)))
(cl-defmethod jm_getMultiPlayerType_0 ((this AllBinaryLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_toStringAppend_1) (cl-defgeneric jm_toStringAppend_1 (this p1)))
(cl-defmethod jm_toStringAppend_1 ((this AllBinaryLayer) l_stringBuffer)
  (if (or (and l_stringBuffer (with-no-warnings (cl-next-method-p)) (cl-find-class 'StringMaker) (not (JR.instanceOf l_stringBuffer 'StringMaker)))) (cl-call-next-method)
  (let (l_commonSeps l_positionStrings l_commonLabels)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_positionStrings (PositionStrings.jm_getInstance_0))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COLON))
        (jm_append_1 l_stringBuffer (AllBinaryLayer.jstatic_TYPE))
        (jm_appendint_1 l_stringBuffer (jm_getType_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_X_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getXP_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Y_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getYP_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Z_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getZP_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_WIDTH_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getWidth_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 l_stringBuffer (jm_getHeight_0 this))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AllBinaryLayer))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_toStringAppend_1 this l_stringBuffer)
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "AllBinaryLayer" "Layer")
(JR.inheritStatics "AllBinaryLayer" "LayerInterface")


(JR.classPackage "AllBinaryLayer" "org.allbinary.layer")

