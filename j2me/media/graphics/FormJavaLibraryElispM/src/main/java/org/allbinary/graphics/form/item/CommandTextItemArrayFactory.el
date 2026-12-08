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
;;;; package org.allbinary.graphics.form.item

(defclass CommandTextItemArrayFactory (JObject)
  ((f_list :initform nil)
   (f_visitorInterface :initform nil)))

    
(defun CommandTextItemArrayFactory.jnew_1 (l_visitorInterface)
  (let ((this (make-instance 'CommandTextItemArrayFactory)))
    (CommandTextItemArrayFactory.jinit_1 this l_visitorInterface)
    this))

(defun CommandTextItemArrayFactory.jinit_1 (this l_visitorInterface)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_visitorInterface) l_visitorInterface)))
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this CommandTextItemArrayFactory) l_vector l_backgroundBasicColor l_foregroundBasicColor)
  (let (l_vectorUtil l_size l_textItem l_priorityLimit l_displayInfo l_isLargeEnoughDisplayForBigMenu l_command l_aBoolean l_index l_textItemArray l_size2)
    (cl-block jreturn
        (setf l_vectorUtil (VectorUtil.jm_getInstance_0))
        (setf l_size (jm_getSize_1 l_vectorUtil l_vector))
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (setf l_textItem nil)
        (setf l_priorityLimit 7)
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_isLargeEnoughDisplayForBigMenu (or (and (jm_isPortrait_0 l_displayInfo) (>= (jm_getLastHeight_0 l_displayInfo) (slot-value (ScreenInfo.jm_getInstance_0) 'f_MEDIUM_WIDTH))) (and (not (jm_isPortrait_0 l_displayInfo)) (>= (jm_getLastWidth_0 l_displayInfo) (slot-value (ScreenInfo.jm_getInstance_0) 'f_MEDIUM_WIDTH)))))
        (if (and (not l_isLargeEnoughDisplayForBigMenu) (> l_size 3))
            (progn
            (setf l_priorityLimit 3)))
        (setf l_command nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_command (jm_elementAt_2 l_vectorUtil l_vector l_index))
            (if (< (jm_getPriority_0 l_command) l_priorityLimit)
                (progn
                (setf l_aBoolean (jm_visit_1 (JR.lexicalField this 'f_visitorInterface) l_command))
                (if (jm_booleanValue_0 l_aBoolean)
                    (progn
                    (setf l_textItem (CommandTextItem.jnew_5 l_command (LcduiImageItem.jstatic_LAYOUT_DEFAULT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) l_backgroundBasicColor l_foregroundBasicColor))
                    (jm_add_1 (JR.lexicalField this 'f_list) l_textItem))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_textItemArray (JR.newArray nil (jm_size_0 (JR.lexicalField this 'f_list))))
        (setf l_size2 (length l_textItemArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf (aref l_textItemArray l_index) (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_textItemArray))))


(JR.classPackage "CommandTextItemArrayFactory" "org.allbinary.graphics.form.item")

