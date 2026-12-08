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

(defclass CustomTextBox (GameCommandCanvas)
  ((f_textFieldItem :initform nil)
   (f_inputFactory :initform nil)))

(JR.registerInterfaces (quote CustomTextBox) (quote (RawKeyEventListener )))

    
(defun CustomTextBox.jnew_8 (l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'CustomTextBox)))
    (CustomTextBox.jinit_8 this l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun CustomTextBox.jinit_8 (this l_cmdListener l_label l_text l_maxSize l_constraints l_font l_backgroundBasicColor l_foregroundBasicColor)
  (let (l_stringUtil l_textFieldItem)
    (cl-block jreturn
        (progn (JR.superInit "GameCommandCanvas" 4 this l_cmdListener l_label l_backgroundBasicColor l_foregroundBasicColor)
    
    (setf (slot-value this 'f_inputFactory) (InputFactory.jm_getInstance_0)) nil)
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_textFieldItem (ABTextFieldItem.jnew_10 this (TextItemVisitor.jnew_0) (slot-value l_stringUtil 'f_EMPTY_STRING) (slot-value l_stringUtil 'f_EMPTY_STRING) l_maxSize 0 (slot-value l_stringUtil 'f_EMPTY_STRING) l_font l_backgroundBasicColor l_foregroundBasicColor))
        (jm_setString_1 l_textFieldItem l_text)
        (setf (JR.lexicalField this 'f_textFieldItem) l_textFieldItem)
        (jm_setTitle_1 this l_label)))
  this)

    
(unless (fboundp 'jm_submit_0) (cl-defgeneric jm_submit_0 (this)))
(cl-defmethod jm_submit_0 ((this CustomTextBox))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEventRaw_3) (cl-defgeneric jm_onEventRaw_3 (this p1 p2 p3)))
(cl-defmethod jm_onEventRaw_3 ((this CustomTextBox) l_keyCode l_deviceId l_repeated)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) l_keyCode)) this "onEvent")
        (jm_keyPressedByDevice_2 this l_keyCode l_deviceId))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this CustomTextBox) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyPressedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this CustomTextBox) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyReleasedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyRepeated_1) (cl-defgeneric jm_keyRepeated_1 (this p1)))
(cl-defmethod jm_keyRepeated_1 ((this CustomTextBox) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyRepeatedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this CustomTextBox) l_keyCode l_deviceId)
  (let (l_platformKeyFactory l_input)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_PRESSED))
            (setf l_platformKeyFactory (PlatformKeyFactory.jm_getInstance_0))
            (setf l_input (jm_getInstanceById_1 (JR.lexicalField this 'f_inputFactory) l_keyCode))
            (if (jm_isSubmission_1 l_platformKeyFactory l_input)
                (progn
                (jm_submit_0 this))
                (progn
                (jm_keyPressed_1 (JR.lexicalField this 'f_textFieldItem) l_keyCode)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_PRESSED) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (cl-defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyReleasedByDevice_2 ((this CustomTextBox) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this CustomTextBox) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_backgroundColor))
        (jm_fillRect_4 l_graphics 0 0 (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfo)))
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_foregroundColor))
        (if (not (J2MEUtil.jm_isJ2ME_0))
            (progn
            (jm_drawString_4 l_graphics (jm_getTitle_0 this) 8 1 0)))
        (jm_paintXY_3 this l_graphics 8 (JR.i32 (+ (jm_getHeight_0 (jm_getFont_0 l_graphics)) 2)))
        (JR.superCall (quote GameCommandCanvas) (function jm_paint_1) this l_graphics)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this CustomTextBox) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_textFieldItem) l_graphics l_x l_y))))

    
(unless (fboundp 'jm_getTextFieldItem_0) (cl-defgeneric jm_getTextFieldItem_0 (this)))
(cl-defmethod jm_getTextFieldItem_0 ((this CustomTextBox))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_textFieldItem)))))
(JR.inheritStatics "CustomTextBox" "GameCommandCanvas")
(JR.inheritStatics "CustomTextBox" "RawKeyEventListener")


(JR.classPackage "CustomTextBox" "org.allbinary.graphics.form.item")

