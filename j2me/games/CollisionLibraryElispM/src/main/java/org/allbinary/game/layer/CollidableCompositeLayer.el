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

(defclass CollidableCompositeLayer (AllBinaryGameLayer)
  ((f_collidableInferface :initform nil)))

(JR.registerInterfaces (quote CollidableCompositeLayer) (quote (CollidableInterfaceCompositeInterface )))

(defvar CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER :jnone)
(defun CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER ()
  (when (eq CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER :jnone) (setq CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER nil) (setq CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER)
(defun CollidableCompositeLayer.jset_NULL_COLLIDABLE_COMPOSITE_LAYER (value) (setq CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER value))
(gv-define-simple-setter CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER CollidableCompositeLayer.jset_NULL_COLLIDABLE_COMPOSITE_LAYER)

    
(defun CollidableCompositeLayer.jm_getNullInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER) (CollidableCompositeLayer.jnew_4 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (RectangleFactory.jstatic_SINGLETON) (ViewPositionBase.jstatic_NULL_VIEW_POSITION) (CollidableNeverCollideBehaviorFactory.jm_getInstance_0)))))
        (cl-return-from jreturn (CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER)))))

    
(defun CollidableCompositeLayer.jnew_4 (l_name l_layerInfo l_viewPosition l_collidableBaseBehaviorFactory)
  (let ((this (make-instance 'CollidableCompositeLayer)))
    (CollidableCompositeLayer.jinit_4 this l_name l_layerInfo l_viewPosition l_collidableBaseBehaviorFactory)
    this))

(defun CollidableCompositeLayer.jinit_4 (this l_name l_layerInfo l_viewPosition l_collidableBaseBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryGameLayer" 3 this l_name l_layerInfo l_viewPosition)
    (setf (slot-value this 'f_collidableInferface) (jm_createBehavior_0 (CollidableNeverCollideBehaviorFactory.jm_getInstance_0))) nil)
        (if (not (eq l_collidableBaseBehaviorFactory (CollidableNeverCollideBehaviorFactory.jm_getInstance_0)))
            (progn
            (jm_setCollidableInferface_1 this (jm_createBehavior_0 l_collidableBaseBehaviorFactory))))))
  this)

    
(unless (fboundp 'jm_getArtificialIntelligenceInterface_0) (cl-defgeneric jm_getArtificialIntelligenceInterface_0 (this)))
(cl-defmethod jm_getArtificialIntelligenceInterface_0 ((this CollidableCompositeLayer))
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this)
        (cl-return-from jreturn (ArtificialIntelligence.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getCollidableInferface_0) (cl-defgeneric jm_getCollidableInferface_0 (this)))
(cl-defmethod jm_getCollidableInferface_0 ((this CollidableCompositeLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_collidableInferface)))))

    
(unless (fboundp 'jm_setCollidableInferface_1) (cl-defgeneric jm_setCollidableInferface_1 (this p1)))
(cl-defmethod jm_setCollidableInferface_1 ((this CollidableCompositeLayer) l_collidableInferface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_collidableInferface) l_collidableInferface))))

    
(unless (fboundp 'jm_implmentsCollidableInterface_0) (cl-defgeneric jm_implmentsCollidableInterface_0 (this)))
(cl-defmethod jm_implmentsCollidableInterface_0 ((this CollidableCompositeLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toStringAppend_1) (cl-defgeneric jm_toStringAppend_1 (this p1)))
(cl-defmethod jm_toStringAppend_1 ((this CollidableCompositeLayer) l_stringBuffer)
  (let (l_commonSeps)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (JR.superCall (quote AllBinaryGameLayer) (function jm_toStringAppend_1) this l_stringBuffer)
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getCollidableInferface_0 this))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CollidableCompositeLayer))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_toStringAppend_1 this l_stringBuffer)
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "CollidableCompositeLayer" "AllBinaryGameLayer")
(JR.inheritStatics "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface")


(JR.classPackage "CollidableCompositeLayer" "org.allbinary.game.layer")

