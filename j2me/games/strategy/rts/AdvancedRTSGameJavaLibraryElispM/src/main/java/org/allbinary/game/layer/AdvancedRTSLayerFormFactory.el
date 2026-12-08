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
;;;; package org.allbinary.game.layer

(defclass AdvancedRTSLayerFormFactory (RTSLayerFormFactory)
  ((f_logUtil :initform nil)
   (f_scrollSelectionForm :initform nil)))

    
(defun AdvancedRTSLayerFormFactory.jnew_2 (l_label l_itemArrayFactoryInterface)
  (let ((this (make-instance 'AdvancedRTSLayerFormFactory)))
    (AdvancedRTSLayerFormFactory.jinit_2 this l_label l_itemArrayFactoryInterface)
    this))

(defun AdvancedRTSLayerFormFactory.jinit_2 (this l_label l_itemArrayFactoryInterface)
  (JR.superInit "RTSLayerFormFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_scrollSelectionForm l_items l_commonStrings)
    (cl-block jreturn
        (setf l_scrollSelectionForm (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))
        (condition-case jcaught (progn
            (setf l_items (jm_getItems_0 l_itemArrayFactoryInterface))
            (setf l_scrollSelectionForm (RTSScrollSelectionFormFactory.jm_getInstance_2 l_label l_items))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_scrollSelectionForm) l_scrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AdvancedRTSLayerFormFactory) l_rtsLayer)
  (if (or (and l_rtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'RTSLayer) (not (JR.instanceOf l_rtsLayer 'RTSLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scrollSelectionForm))))))
(JR.inheritStatics "AdvancedRTSLayerFormFactory" "RTSLayerFormFactory")


(JR.classPackage "AdvancedRTSLayerFormFactory" "org.allbinary.game.layer")

