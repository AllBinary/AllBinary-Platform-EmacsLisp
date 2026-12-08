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

(defclass LayerInterface (JObject)
  ())

(JR.registerInterfaces (quote LayerInterface) (quote (NamedInterface PaintableInterface GroupInterfaceCompositeInterface PositionInterface )))

(defun LayerInterface.jnew_0 ()
  (let ((this (make-instance 'LayerInterface)))
    (LayerInterface.jinit_0 this)
    this))

(defun LayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHeight")))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWidth")))

    
(unless (fboundp 'jm_getHalfHeight_0) (cl-defgeneric jm_getHalfHeight_0 (this)))
(cl-defmethod jm_getHalfHeight_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHalfHeight")))

    
(unless (fboundp 'jm_getHalfWidth_0) (cl-defgeneric jm_getHalfWidth_0 (this)))
(cl-defmethod jm_getHalfWidth_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHalfWidth")))

    
(unless (fboundp 'jm_getXP_0) (cl-defgeneric jm_getXP_0 (this)))
(cl-defmethod jm_getXP_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getXP")))

    
(unless (fboundp 'jm_getYP_0) (cl-defgeneric jm_getYP_0 (this)))
(cl-defmethod jm_getYP_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getYP")))

    
(unless (fboundp 'jm_getZP_0) (cl-defgeneric jm_getZP_0 (this)))
(cl-defmethod jm_getZP_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getZP")))

    
(unless (fboundp 'jm_getX2_0) (cl-defgeneric jm_getX2_0 (this)))
(cl-defmethod jm_getX2_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getX2")))

    
(unless (fboundp 'jm_getY2_0) (cl-defgeneric jm_getY2_0 (this)))
(cl-defmethod jm_getY2_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getY2")))

    
(unless (fboundp 'jm_getZ2_0) (cl-defgeneric jm_getZ2_0 (this)))
(cl-defmethod jm_getZ2_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getZ2")))

    
(unless (fboundp 'jm_isVisible_0) (cl-defgeneric jm_isVisible_0 (this)))
(cl-defmethod jm_isVisible_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isVisible")))

    
(unless (fboundp 'jm_moveDXYZ_3) (cl-defgeneric jm_moveDXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_moveDXYZ_3 ((this LayerInterface) l_dx l_dy l_dz)
  (JR.throw (JR.newException "AbstractMethodError" "moveDXYZ")))

    
(unless (fboundp 'jm_setVisible_1) (cl-defgeneric jm_setVisible_1 (this p1)))
(cl-defmethod jm_setVisible_1 ((this LayerInterface) l_visible)
  (JR.throw (JR.newException "AbstractMethodError" "setVisible")))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (cl-defgeneric jm_implmentsTickableInterface_0 (this)))
(cl-defmethod jm_implmentsTickableInterface_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "implmentsTickableInterface")))

    
(unless (fboundp 'jm_implmentsCollidableInterface_0) (cl-defgeneric jm_implmentsCollidableInterface_0 (this)))
(cl-defmethod jm_implmentsCollidableInterface_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "implmentsCollidableInterface")))

    
(unless (fboundp 'jm_implmentsGameInputInterface_0) (cl-defgeneric jm_implmentsGameInputInterface_0 (this)))
(cl-defmethod jm_implmentsGameInputInterface_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "implmentsGameInputInterface")))

    
(unless (fboundp 'jm_implmentsArtificialIntelligenceCompositeInterface_0) (cl-defgeneric jm_implmentsArtificialIntelligenceCompositeInterface_0 (this)))
(cl-defmethod jm_implmentsArtificialIntelligenceCompositeInterface_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "implmentsArtificialIntelligenceCompositeInterface")))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this LayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getType")))
(JR.inheritStatics "LayerInterface" "NamedInterface")
(JR.inheritStatics "LayerInterface" "PaintableInterface")
(JR.inheritStatics "LayerInterface" "GroupInterfaceCompositeInterface")
(JR.inheritStatics "LayerInterface" "PositionInterface")


(JR.classPackage "LayerInterface" "org.allbinary.layer")

