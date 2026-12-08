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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass ColorAtActionScriptConditionJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_colorAtActionScriptConditionInterface :initform nil)
   (f_blueJLabel :initform nil)
   (f_colorAtActionJButton :initform nil)
   (f_colorAtActionJDialog :initform nil)
   (f_colorAtXJTextField :initform nil)
   (f_colorAtYJTextField :initform nil)
   (f_colorRangeJLabel :initform nil)
   (f_greenJLabel :initform nil)
   (f_jLabel1 :initform nil)
   (f_locationJLabel :initform nil)
   (f_maxBlueJTextField :initform nil)
   (f_maxGreenJTextField :initform nil)
   (f_maxJLabel :initform nil)
   (f_maxRedJTextField :initform nil)
   (f_minBlueJTextField :initform nil)
   (f_minGreenJTextField :initform nil)
   (f_minJLabel :initform nil)
   (f_minRedJTextField :initform nil)
   (f_okJButton :initform nil)
   (f_redJLabel :initform nil)
   (f_titleJLabel :initform nil)
   (f_xJLabel :initform nil)
   (f_yJLabel :initform nil)))

    
(defun ColorAtActionScriptConditionJPanel.jnew_1 (l_colorAtActionScriptConditionInterface)
  (let ((this (make-instance 'ColorAtActionScriptConditionJPanel)))
    (ColorAtActionScriptConditionJPanel.jinit_1 this l_colorAtActionScriptConditionInterface)
    this))

(defun ColorAtActionScriptConditionJPanel.jinit_1 (this l_colorAtActionScriptConditionInterface)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_colorAtActionScriptConditionInterface) l_colorAtActionScriptConditionInterface)
        (jm_set_0 this)))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this ColorAtActionScriptConditionJPanel))
  (let (l_colorRangeInterface)
    (cl-block jreturn
        (setf l_colorRangeInterface (jm_getColorRangeInterface_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)))
        (jm_setText_1 (jm_getMinRedJTextField_0 this) (JR.str (jm_getMinRed_0 l_colorRangeInterface)))
        (jm_setText_1 (jm_getMaxRedJTextField_0 this) (JR.str (jm_getMaxRed_0 l_colorRangeInterface)))
        (jm_setText_1 (jm_getMinGreenJTextField_0 this) (JR.str (jm_getMinGreen_0 l_colorRangeInterface)))
        (jm_setText_1 (jm_getMaxGreenJTextField_0 this) (JR.str (jm_getMaxGreen_0 l_colorRangeInterface)))
        (jm_setText_1 (jm_getMinBlueJTextField_0 this) (JR.str (jm_getMinBlue_0 l_colorRangeInterface)))
        (jm_setText_1 (jm_getMaxBlueJTextField_0 this) (JR.str (jm_getMaxBlue_0 l_colorRangeInterface)))
        (jm_setText_1 (jm_getColorAtXJTextField_0 this) (JR.str (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)) 'f_x)))
        (jm_setText_1 (jm_getColorAtYJTextField_0 this) (JR.str (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)) 'f_y)))
        (jm_log_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this ColorAtActionScriptConditionJPanel))
  (let (l_colorRangeInterface l_xString l_yString)
    (cl-block jreturn
        (setf l_colorRangeInterface (jm_getColorRangeInterface_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)))
        (jm_setMinRed_1 l_colorRangeInterface (jm_intValue_0 (JR.str (jm_getText_0 (jm_getMinRedJTextField_0 this)))))
        (jm_setMaxRed_1 l_colorRangeInterface (jm_intValue_0 (JR.str (jm_getText_0 (jm_getMaxRedJTextField_0 this)))))
        (jm_setMinGreen_1 l_colorRangeInterface (jm_intValue_0 (JR.str (jm_getText_0 (jm_getMinGreenJTextField_0 this)))))
        (jm_setMaxGreen_1 l_colorRangeInterface (jm_intValue_0 (JR.str (jm_getText_0 (jm_getMaxGreenJTextField_0 this)))))
        (jm_setMinBlue_1 l_colorRangeInterface (jm_intValue_0 (JR.str (jm_getText_0 (jm_getMinBlueJTextField_0 this)))))
        (jm_setMaxBlue_1 l_colorRangeInterface (jm_intValue_0 (JR.str (jm_getText_0 (jm_getMaxBlueJTextField_0 this)))))
        (setf l_xString (jm_getText_0 (jm_getColorAtXJTextField_0 this)))
        (if (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_xString)) (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) l_xString))
            (progn
            (setf (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)) 'f_x) (Integer.jm_parseInt_1 l_xString))))
        (setf l_yString (jm_getText_0 (jm_getColorAtYJTextField_0 this)))
        (if (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_yString)) (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) l_yString))
            (progn
            (setf (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)) 'f_y) (Integer.jm_parseInt_1 l_xString))))
        (jm_log_0 (JR.lexicalField this 'f_colorAtActionScriptConditionInterface)))))

    
(unless (fboundp 'jm_getColorAtXJTextField_0) (cl-defgeneric jm_getColorAtXJTextField_0 (this)))
(cl-defmethod jm_getColorAtXJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorAtXJTextField)))))

    
(unless (fboundp 'jm_setColorAtXJTextField_1) (cl-defgeneric jm_setColorAtXJTextField_1 (this p1)))
(cl-defmethod jm_setColorAtXJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_colorAtXJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorAtXJTextField) l_colorAtXJTextField))))

    
(unless (fboundp 'jm_getColorAtYJTextField_0) (cl-defgeneric jm_getColorAtYJTextField_0 (this)))
(cl-defmethod jm_getColorAtYJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorAtYJTextField)))))

    
(unless (fboundp 'jm_setColorAtYJTextField_1) (cl-defgeneric jm_setColorAtYJTextField_1 (this p1)))
(cl-defmethod jm_setColorAtYJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_colorAtYJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorAtYJTextField) l_colorAtYJTextField))))

    
(unless (fboundp 'jm_getMaxBlueJTextField_0) (cl-defgeneric jm_getMaxBlueJTextField_0 (this)))
(cl-defmethod jm_getMaxBlueJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxBlueJTextField)))))

    
(unless (fboundp 'jm_setMaxBlueJTextField_1) (cl-defgeneric jm_setMaxBlueJTextField_1 (this p1)))
(cl-defmethod jm_setMaxBlueJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_maxBlueJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxBlueJTextField) l_maxBlueJTextField))))

    
(unless (fboundp 'jm_getMaxGreenJTextField_0) (cl-defgeneric jm_getMaxGreenJTextField_0 (this)))
(cl-defmethod jm_getMaxGreenJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxGreenJTextField)))))

    
(unless (fboundp 'jm_setMaxGreenJTextField_1) (cl-defgeneric jm_setMaxGreenJTextField_1 (this p1)))
(cl-defmethod jm_setMaxGreenJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_maxGreenJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxGreenJTextField) l_maxGreenJTextField))))

    
(unless (fboundp 'jm_getMaxRedJTextField_0) (cl-defgeneric jm_getMaxRedJTextField_0 (this)))
(cl-defmethod jm_getMaxRedJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxRedJTextField)))))

    
(unless (fboundp 'jm_setMaxRedJTextField_1) (cl-defgeneric jm_setMaxRedJTextField_1 (this p1)))
(cl-defmethod jm_setMaxRedJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_maxRedJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxRedJTextField) l_maxRedJTextField))))

    
(unless (fboundp 'jm_getMinBlueJTextField_0) (cl-defgeneric jm_getMinBlueJTextField_0 (this)))
(cl-defmethod jm_getMinBlueJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minBlueJTextField)))))

    
(unless (fboundp 'jm_setMinBlueJTextField_1) (cl-defgeneric jm_setMinBlueJTextField_1 (this p1)))
(cl-defmethod jm_setMinBlueJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_minBlueJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minBlueJTextField) l_minBlueJTextField))))

    
(unless (fboundp 'jm_getMinGreenJTextField_0) (cl-defgeneric jm_getMinGreenJTextField_0 (this)))
(cl-defmethod jm_getMinGreenJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minGreenJTextField)))))

    
(unless (fboundp 'jm_setMinGreenJTextField_1) (cl-defgeneric jm_setMinGreenJTextField_1 (this p1)))
(cl-defmethod jm_setMinGreenJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_minGreenJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minGreenJTextField) l_minGreenJTextField))))

    
(unless (fboundp 'jm_getMinRedJTextField_0) (cl-defgeneric jm_getMinRedJTextField_0 (this)))
(cl-defmethod jm_getMinRedJTextField_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_minRedJTextField)))))

    
(unless (fboundp 'jm_setMinRedJTextField_1) (cl-defgeneric jm_setMinRedJTextField_1 (this p1)))
(cl-defmethod jm_setMinRedJTextField_1 ((this ColorAtActionScriptConditionJPanel) l_minRedJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_minRedJTextField) l_minRedJTextField))))

    
(unless (fboundp 'jm_getYJLabel_0) (cl-defgeneric jm_getYJLabel_0 (this)))
(cl-defmethod jm_getYJLabel_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_yJLabel)))))

    
(unless (fboundp 'jm_setYJLabel_1) (cl-defgeneric jm_setYJLabel_1 (this p1)))
(cl-defmethod jm_setYJLabel_1 ((this ColorAtActionScriptConditionJPanel) l_yJLabel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_yJLabel) l_yJLabel))))

    
(unless (fboundp 'jm_getColorAtActionJDialog_0) (cl-defgeneric jm_getColorAtActionJDialog_0 (this)))
(cl-defmethod jm_getColorAtActionJDialog_0 ((this ColorAtActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorAtActionJDialog)))))

    
(unless (fboundp 'jm_setColorAtActionJDialog_1) (cl-defgeneric jm_setColorAtActionJDialog_1 (this p1)))
(cl-defmethod jm_setColorAtActionJDialog_1 ((this ColorAtActionScriptConditionJPanel) l_colorAtActionJDialog)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorAtActionJDialog) l_colorAtActionJDialog))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ColorAtActionScriptConditionJPanel))
  (let (l_colorAtActionJDialogLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorAtActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_locationJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_colorAtXJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_xJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_yJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_colorAtYJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_colorRangeJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_redJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_minJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_maxJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_greenJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_blueJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_minRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_minBlueJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxBlueJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_minGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_colorAtActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_colorAtActionJDialog) (Dimension.jnew_2 350 250))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "              Color At Action Options            ")
        (jm_setText_1 (JR.lexicalField this 'f_locationJLabel) "Location:")
        (jm_setText_1 (JR.lexicalField this 'f_xJLabel) "X:")
        (jm_setText_1 (JR.lexicalField this 'f_yJLabel) "Y:")
        (jm_setText_1 (JR.lexicalField this 'f_colorRangeJLabel) "Color Range")
        (jm_setText_1 (JR.lexicalField this 'f_redJLabel) "Red:")
        (jm_setText_1 (JR.lexicalField this 'f_minJLabel) "Minimum")
        (jm_setText_1 (JR.lexicalField this 'f_maxJLabel) "Maximum")
        (jm_setText_1 (JR.lexicalField this 'f_greenJLabel) "Green:")
        (jm_setText_1 (JR.lexicalField this 'f_blueJLabel) "Blue:")
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_colorAtActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_colorAtActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_colorAtActionJDialog)) l_colorAtActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_colorAtActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout)) (jm_addGroup_2 (jm_addGroup_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addGroup_1 (jm_addGap_3 (jm_addComponent_1 (jm_addGap_3 (jm_addGroup_1 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) (jm_addGroup_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_okJButton)) (jm_addGap_3 (jm_addGroup_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) (jm_addGroup_2 (jm_addGroup_1 (jm_createParallelGroup_2 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) nil) (jm_addGap_3 (jm_addGroup_1 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_blueJLabel)) (JR.lexicalField this 'f_greenJLabel)) (JR.lexicalField this 'f_redJLabel)) (JR.lexicalField this 'f_colorRangeJLabel))) 29 29 29)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addGap_3 (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) (JR.lexicalField this 'f_locationJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_xJLabel)) 18 18 18))) (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_5 (jm_addComponent_4 (jm_addComponent_4 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_minBlueJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_minGreenJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_minJLabel) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_minRedJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_colorAtXJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 40 (Short.jstatic_MAX_VALUE))) 16 16 16))) 6 6 6) (JR.lexicalField this 'f_yJLabel)) 24 24 24) (jm_addComponent_5 (jm_addGroup_2 (jm_addComponent_5 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_maxJLabel) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (jm_addGroup_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) 1 1 1) (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_2 (jm_createParallelGroup_2 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) nil) (JR.lexicalField this 'f_maxBlueJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_maxRedJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 43 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_maxGreenJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_PREFERRED_SIZE) 43 (GroupLayout.jstatic_PREFERRED_SIZE)))) (JR.lexicalField this 'f_colorAtYJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 44 (Short.jstatic_MAX_VALUE))) 22 22 22)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) 33 33 33)))))
        (jm_setVerticalGroup_1 l_colorAtActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout)) (JR.lexicalField this 'f_titleJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) 15 15 15) (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_xJLabel)) (JR.lexicalField this 'f_locationJLabel)) (JR.lexicalField this 'f_colorAtXJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_yJLabel))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_minJLabel)) (JR.lexicalField this 'f_colorRangeJLabel))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_minRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_redJLabel))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_greenJLabel)) (JR.lexicalField this 'f_minGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_colorAtActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_blueJLabel)) (JR.lexicalField this 'f_minBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 17 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_okJButton))) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addGap_3 (jm_createSequentialGroup_0 l_colorAtActionJDialogLayout) 14 14 14) (JR.lexicalField this 'f_colorAtYJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_maxJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_maxRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_maxGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_maxBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))))
        (jm_setPreferredSize_1 this (Dimension.jnew_2 100 0))
        (jm_setText_1 (JR.lexicalField this 'f_colorAtActionJButton) "Edit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_colorAtActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_colorAtActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Color At:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 15 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_colorAtActionJButton))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_colorAtActionJButton)))))))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this ColorAtActionScriptConditionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_update_0 this)
        (jm_setVisible_1 (jm_getColorAtActionJDialog_0 this) nil))))

    
(unless (fboundp 'jm_colorAtActionJButtonActionPerformed_1) (cl-defgeneric jm_colorAtActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_colorAtActionJButtonActionPerformed_1 ((this ColorAtActionScriptConditionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getColorAtActionJDialog_0 this) t))))
(JR.inheritStatics "ColorAtActionScriptConditionJPanel" "JPanel")


(JR.classPackage "ColorAtActionScriptConditionJPanel" "org.allbinary.input.automation.actions.script.condition")

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_ColorAtActionScriptConditionJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

