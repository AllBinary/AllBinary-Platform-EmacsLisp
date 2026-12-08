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
;;;; package org.allbinary.media.image.analysis

(defclass ColorRangeInterface (JObject)
  ())

(defun ColorRangeInterface.jnew_0 ()
  (let ((this (make-instance 'ColorRangeInterface)))
    (ColorRangeInterface.jinit_0 this)
    this))

(defun ColorRangeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMinRed_0) (cl-defgeneric jm_getMinRed_0 (this)))
(cl-defmethod jm_getMinRed_0 ((this ColorRangeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinRed")))

    
(unless (fboundp 'jm_setMinRed_1) (cl-defgeneric jm_setMinRed_1 (this p1)))
(cl-defmethod jm_setMinRed_1 ((this ColorRangeInterface) l_minRed)
  (JR.throw (JR.newException "AbstractMethodError" "setMinRed")))

    
(unless (fboundp 'jm_getMaxRed_0) (cl-defgeneric jm_getMaxRed_0 (this)))
(cl-defmethod jm_getMaxRed_0 ((this ColorRangeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxRed")))

    
(unless (fboundp 'jm_setMaxRed_1) (cl-defgeneric jm_setMaxRed_1 (this p1)))
(cl-defmethod jm_setMaxRed_1 ((this ColorRangeInterface) l_maxRed)
  (JR.throw (JR.newException "AbstractMethodError" "setMaxRed")))

    
(unless (fboundp 'jm_getMinGreen_0) (cl-defgeneric jm_getMinGreen_0 (this)))
(cl-defmethod jm_getMinGreen_0 ((this ColorRangeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinGreen")))

    
(unless (fboundp 'jm_setMinGreen_1) (cl-defgeneric jm_setMinGreen_1 (this p1)))
(cl-defmethod jm_setMinGreen_1 ((this ColorRangeInterface) l_minGreen)
  (JR.throw (JR.newException "AbstractMethodError" "setMinGreen")))

    
(unless (fboundp 'jm_getMaxGreen_0) (cl-defgeneric jm_getMaxGreen_0 (this)))
(cl-defmethod jm_getMaxGreen_0 ((this ColorRangeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxGreen")))

    
(unless (fboundp 'jm_setMaxGreen_1) (cl-defgeneric jm_setMaxGreen_1 (this p1)))
(cl-defmethod jm_setMaxGreen_1 ((this ColorRangeInterface) l_maxGreen)
  (JR.throw (JR.newException "AbstractMethodError" "setMaxGreen")))

    
(unless (fboundp 'jm_getMinBlue_0) (cl-defgeneric jm_getMinBlue_0 (this)))
(cl-defmethod jm_getMinBlue_0 ((this ColorRangeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinBlue")))

    
(unless (fboundp 'jm_setMinBlue_1) (cl-defgeneric jm_setMinBlue_1 (this p1)))
(cl-defmethod jm_setMinBlue_1 ((this ColorRangeInterface) l_minBlue)
  (JR.throw (JR.newException "AbstractMethodError" "setMinBlue")))

    
(unless (fboundp 'jm_getMaxBlue_0) (cl-defgeneric jm_getMaxBlue_0 (this)))
(cl-defmethod jm_getMaxBlue_0 ((this ColorRangeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxBlue")))

    
(unless (fboundp 'jm_setMaxBlue_1) (cl-defgeneric jm_setMaxBlue_1 (this p1)))
(cl-defmethod jm_setMaxBlue_1 ((this ColorRangeInterface) l_maxBlue)
  (JR.throw (JR.newException "AbstractMethodError" "setMaxBlue")))

    
(unless (fboundp 'jm_isInRange_1) (cl-defgeneric jm_isInRange_1 (this p1)))
(cl-defmethod jm_isInRange_1 ((this ColorRangeInterface) l_color)
  (JR.throw (JR.newException "AbstractMethodError" "isInRange")))


(JR.classPackage "ColorRangeInterface" "org.allbinary.media.image.analysis")

